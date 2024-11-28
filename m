From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/tests: better test declaration structure
Date: Thu, 28 Nov 2024 16:28:41 +0000
Message-ID: <359889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359889
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I recently had to add a few tests for lib and found the structure assumed by `runTests` a bit limiting. Currently: 
 
## Tests must be top-level attrs

What I'm used to is e.g. junit where you can nest tests arbitrarily deep using a `@Nested` annotation on classes within your test class. You'd then e.g. have a nested test class for each function which contains all the tests which test that function.

This greatly helps when you need to limit the set of things that you want to test without needing to specify all tests individually or have a boilerplatey naming convention. If you've ever ran the misc tests, you'll know that only running some of them would be very handy indeed. 

Because we are a purely declarative language, we could just nest attrsets for declaration purposes.

## Test attrs must begin with `test`

I find this to be superfluous because it's obvious that it's a test; every attribute is. Ideally you'd instead use the name to describe what the test verifies in natural language. I.e. in Kotlin you'd typically use backticks to name the test methods whatever you, including spaces. 

## Misc

What test frameworks usually also provide are methods to parametrise a test and a DSL of sorts to build custom assertions in a pure manner. I don't see a great need for us to implement that because we already have a pure declarative language with which we build custom assertions as our M.O and can also easily generate tests.

Test frameworks in imperative languages also provide a way to assert multiple things in a single test but we have `testAllTrue` and can just simply re-use test fixtures in `expected` via a let binding.

## Proposal

This is how I'd prefer to declare lib unit tests: 

```Nix
let
  lib = import ../.;
in

lib.runTests2 {
  # This should, by convention, be the name of the function under test for easy
  # and simple discoverability
  notEquals = {
    # Individual test names are short human-readable descriptions of what the
    # test verifies
    "foo is not equal to bar" = {
      # Individual tests are structured like before
      expression = lib.notEquals "foo" "bar";
      # We could perhaps also imply that `expected` is true by default but that
      # would probably be surprising/not obvious.
      expected = true;
    };
    "foo is equal to foo" = {
      expression = lib.notEquals "foo" "foo";
      expected = false;
    };

    # We can nest even further to split e.g. tests that test a certain important
    # special case. Eval'ing the `notEqual` attr would recursively eval all
    # nested tests too.
    "NaN special case" =
      let
        inherit (builtins.fromTOML "nan = nan") nan;
      in
      {
        "NaN is never equal to NaN" = {
          expression = lib.notEquals nan nan;
          expected = true;
        };
        "Batman!" = {
          expression = lib.concatStringsSep "" (lib.genList (_: toString nan) 16);
          expected = "nannannannannannannannannannannannannannannannan";
        };
        # You'd have a bunch more tests here to justify making it a sub-section of course
      };
  };
}
```

Please let me know what you think.

What I'm not sure about is how the return type of eval'ing this would work. Ideally, we'd want an attrset so that we can do e.g. `nix-instantiate --eval --strict -A notEqual` which would eval only the test subtree for that function.

We would want a way to only show failures though which is what happens in the current `runTests`. 

## Future work/things to think about

- Running all tests but a certain set of tests
- Running only the top-level tests of a nested test

cc @roberth @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359889
