From: "Gastove" <Gastove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/buildDotnetModule -- cannot get package to build
Date: Sun, 15 Jun 2025 17:07:38 +0000
Message-ID: <417016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417016
X-GitHub-Login: Gastove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to build a fairly minimal dotnet application fails in several ways. I can generate a `deps.json` using `nuget-to-json`, but I cannot generate one with `passthru.fetch-deps`. While `fetch-deps` will build, it always fails with `Read-onlyfile system` (which, I mean, true, it is): 

```
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/store/nahhdksqqhhna3cfirrqqhl29h6x8c71-dotnet-sdk-9.0.204/share/dotnet/sdk/9.0.204/NuGet.targets(175,5): error : Read-only file system : '/nix/store/obj' [/nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj]
```

Once I have a `deps.json` generated, the project fails to build: 

```
error: builder for '/nix/store/xv0h8i621k4jyw6ay2hypbg48ydbapgw-go-north-server-0.0.1.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/drx76gla8cr6afq3lcj34j21h8whfs3l-n226pyv05wnsp6kb8f467vwk45yv7s8p-source
       > source root is n226pyv05wnsp6kb8f467vwk45yv7s8p-source
       > Running phase: patchPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       >
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Executing dotnetConfigureHook
       >   Determining projects to restore...
       > /nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj : error NU1301: Unable to load the service index for source https://api.nuget.org/v3/index.json.
       > /nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj : error NU1301:   Resource temporarily unavailable (api.nuget.org:443)
       > /nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj : error NU1301:   Resource temporarily unavailable
       >   Failed to restore /nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj (in 5.95 sec).
       For full logs, run:
         nix log /nix/store/xv0h8i621k4jyw6ay2hypbg48ydbapgw-go-north-server-0.0.1.drv
```

Using dotnet 9, NixOS 25.11, unstable nixpkgs. 

### Steps to reproduce

# Flake 
I'm using this flake:
```
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
    };
    
    dotnet-version = "9_0";    

    go-north-server = pkgs.buildDotnetModule {
      pname = "go-north-server";
      version = "0.0.1";
      src = ./.;
      projectFile = ./src/GoNorth/GoNorth.fsproj;
      dotnet-sdk = pkgs.dotnetCorePackages."sdk_${dotnet-version}";
      dotnet-runtime = pkgs.dotnetCorePackages."sdk_${dotnet-version}";
      nugetDeps = ./deps.json;
    };

  in
    {

      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          dotnetCorePackages."sdk_${dotnet-version}"
          nuget-to-json
        ];
      };

      packages.${system} = {
        inherit go-north-server;
        default = go-north-server;
      };

  };
}
```

I'm testing this with a basic [Giraffe](https://github.com/giraffe-fsharp/Giraffe) webserver project. So, once the devshell is ready: 

1. Install the Giraffe template: `dotnet new install "giraffe-template::*"`
2. Scaffold out the code: `dotnet new giraffe -o src/GoNorth`
3. Open up the `GoNorth.fsproj` and update `net8.8` to `net9.0`. 
4. `dotnet restore src/GoNorth --packages out`
5. `nuget-to-json out | save -f deps.json` (I'm on nushell, this is exactly equivalent to `nuget-to-json out > deps.json`). 
6. Make sure everything is added to git 
7. `nix build`


### Expected behaviour

The project should build "normally" -- no errors, runnable artifact in `result`, etc. 

### Screenshots

_No response_

### Relevant log output

```console
❯  nix log /nix/store/xv0h8i621k4jyw6ay2hypbg48ydbapgw-go-north-server-0.0.1.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/drx76gla8cr6afq3lcj34j21h8whfs3l-n226pyv05wnsp6kb8f467vwk45yv7s8p-source
source root is n226pyv05wnsp6kb8f467vwk45yv7s8p-source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj : error NU1301: Unable to load the service index for source https://api.nuget.org/v3/index.json.
/nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj : error NU1301:   Resource temporarily unavailable (api.nuget.org:443)
/nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj : error NU1301:   Resource temporarily unavailable
  Failed to restore /nix/store/a5qsfvx6999rx7vqcr0dpakbl82jmxav-GoNorth.fsproj (in 5.95 sec).
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417016
