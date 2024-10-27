From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kin-openapi: init at 0.128.0
Date: Sun, 27 Oct 2024 14:21:47 +0000
Message-ID: <351487.rc1818110831@nixpkgs.nixlore.dev>
In-Reply-To: <351487.patch.a88de6ff8c7a@nixpkgs.nixlore.dev>
References: <351487@nixpkgs.nixlore.dev> <351487.patch.a88de6ff8c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351487#discussion_r1818110831
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kin-openapi/package.nix b/pkgs/by-name/ki/kin-openapi/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      skippedTests = [
> +        "TestExtraSiblingsInRemoteRef"
> +        "TestIssue495WithDraft04"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  subPackage = "cmd/validate";

```suggestion
  subPackages = [ "cmd/validate" ];
```
