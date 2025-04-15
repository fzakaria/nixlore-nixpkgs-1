From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: init at 0.10.3-etke39
Date: Tue, 15 Apr 2025 12:28:07 +0000
Message-ID: <397055.rc2044412421@nixpkgs.nixlore.dev>
In-Reply-To: <397055.rc2042632181@nixpkgs.nixlore.dev>
References: <397055@nixpkgs.nixlore.dev> <397055.rc2042632181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397055#discussion_r2044412421
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synapse-admin-etkecc/package.nix b/pkgs/by-name/sy/synapse-admin-etkecc/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  nodejs,
> +  nix-update-script,
> +  writers,
> +}:

I found this:

```
    assert lib.asserts.assertMsg (
      !lib.strings.hasInfix "=" name
    ) "kernel parameter cannot have '=' in name";
```
