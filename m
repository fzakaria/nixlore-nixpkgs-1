From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.stem: wrong lib version for nixpkgs version
Date: Wed, 18 Jun 2025 14:29:36 +0000
Message-ID: <417871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417871
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Currently the derivation is as follows:

~~~
buildPythonPackage rec {
  pname = "stem";
  version = "1.8.3-unstable-2024-02-13";

  disabled = pythonOlder "3.6";

  pyproject = true;

  src = fetchFromGitHub {
    owner = "torproject";
    repo = "stem";
    rev = "9a9c7d43a7fdcde6d4a9cf95b831fb5e5923a160";
    hash = "sha256-Oc73Jx31SLzuhT9Iym5HHszKfflKZ+3aky5flXudvmI=";
  };
~~~

the rev is wrong.  https://github.com/torproject/stem/blob/9a9c7d43a7fdcde6d4a9cf95b831fb5e5923a160/stem/__init__.py#L521

as shown, this is version 1.8.0   I suspect this might also be the reason why packages such as onionshare don't work.

I know that 1.8.0 is broken when trying to build onionprobe, but 1.8.3 works.



Workaround I found: overriding it with

~~~
   (stem.overridePythonAttrs (old: {                                                                                                                                                                                                   
                                                                                                                                                                                                                                         
       src = pkgs.fetchFromGitHub {                                                                                                                                                                                                      
       owner = "torproject";                                                                                                                                                                                                           
       repo = "stem";                                                                                                                                                                                                                  
       rev = "2074fdeeaee0d6c0b9a7c049cd1fbf57c371e7f8";                                                                                                                                                                               
         hash = "sha256-FK7ldpOGEQ+VYLgwL7rGSGNtD/2iz11b0YOa78zNGDk=";                                                                                                                                                                   
       };                                                                                                                                                                                                                                
       patches = [ ];                                                                                                                                                                                                                    
     doCheck = false;                                                                                                                                                                                                                  
    }))                
~~~

### Steps to reproduce

Go here => https://github.com/NixOS/nixpkgs/blob/36ab78dab7da2e4e27911007033713bab534187b/pkgs/development/python-modules/stem/default.nix#L24

Copy the rev

Go to the torproject/stem repo and open the commit, then browse to the __init__file

### Expected behaviour

getting stem version 1.8.3

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250613.5f4f306`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/4526ywn6bdcp8fi4b5fzq6311sgh0y0q-source`



### Notify maintainers

@dotlambda 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417871
