From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Thu, 17 Jul 2025 19:42:09 +0000
Message-ID: <412029.c3085263295@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3085263295
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a proposition for the `generate` / helper function API, and I would like to get feedback on it. This is inspired by home-manager, which does something similar for their implementation.

Instead of having five different attrsets for one kdl document, what if we just had one, but with underscore attributes to represent some of kdl's special attributes? The input attrset would look something like this:

```kdl
input = {
  _type = null; # a kdl compatible type declaration, would likely be a string in nix primitives
  _props = {
    prop1 = "foo";
    prop2 = "bar";
  };
  _values = [true false null "baz" 5];

  # the following two attributes would be if props and type aren't needed
  single_value_node = "value"; # this woul
  multiple_values_node = ["value1" "value2"];

  # finally, if props / type are needed
  complex_node = {
    _props = {
      prop3 = "foo";
      prop4 = "bar";
  };
};
```

This would allow for setting a whole document into a single attrset, albeit introducing some complexity with type polymorphism (a value can be an attrset with `_type`, `_props` etc., a single value or a list for multiple values).

Curious to get feedback on this, as this would make it more wieldy for module consumers, but might make the implementation a little convoluted (but to be fair, so is KDL...).
