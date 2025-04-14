From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: init at 0.10.3-etke39
Date: Mon, 14 Apr 2025 17:51:18 +0000
Message-ID: <397055.rc2042632181@nixpkgs.nixlore.dev>
In-Reply-To: <397055.patch.2e4e1472df72@nixpkgs.nixlore.dev>
References: <397055@nixpkgs.nixlore.dev> <397055.patch.2e4e1472df72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397055#discussion_r2042632181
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

```suggestion
  baseUrl ? null,
}:
```
please add this parameter and an assertion that fails when it's something else then null

error message should be something like `Please use .withConfig` instead

as this was the old way to configure this
