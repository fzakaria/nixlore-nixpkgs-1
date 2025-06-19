From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 17:16:57 +0000
Message-ID: <417959.rc2157422457@nixpkgs.nixlore.dev>
In-Reply-To: <417959.rc2156670071@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.rc2156670071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2157422457
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  modRoot = "foxglove";
> +
> +  doCheck = false;

I've now quickly looked into it, seems upstream are one of these people who think tests should run with all permissions and internet access.

But a good chunk are proper unit-tests and can be made working using:
```nix
  checkFlags =
    let
      skippedTests = [
        "TestDoExport"
        "TestExport"
        "TestExportCommand"
        "TestImport"
        "TestImportCommand"
        "TestLogin"
        "TestLoginCommand"
      ];
    in
    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
```

You can add `"-v"` to `checkFlags` to see the tests that are then actually run, for testing.

(Funnily enough; tests under `TestLogin{,Command}` actually succeed in the sandbox even though they shouldn't, they are just completely broken. So I'd exclude them on the basis that they should _not_ work if they were properly written.)
