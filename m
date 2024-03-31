From: "hennk" <hennk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetryPlugins.poeblix: renamed from poetryPlugins.poetry-plugin-poeblix
Date: Sun, 31 Mar 2024 12:25:18 +0000
Message-ID: <300432.rc1545642260@nixpkgs.nixlore.dev>
In-Reply-To: <300432.rc1545597148@nixpkgs.nixlore.dev>
References: <300432@nixpkgs.nixlore.dev> <300432.rc1545597148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300432#discussion_r1545642260
X-GitHub-Login: hennk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/plugins/poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
> @@ -16,20 +17,22 @@ buildPythonPackage rec {
> [...]
> -  doCheck = false;
> +  buildInputs = [
> +    poetry
> +  ];
> +
>    pythonImportsCheck = ["poeblix"];
>  
> +  # Needs a working poetry with this plugin already installed

You are right, pspec would be needed, also. But in a quick test locally, I bypassed pspec by executing pytest manually. And the tests start executing, but then fail, as they execute the plugin directly through poetry: https://github.com/spoorn/poeblix/blob/main/test/test_walkthrough.py#L10 , so they depend on having installed the plugin in poetry beforehand. This is also mentioned upstream at https://github.com/spoorn/poeblix/tree/main?tab=readme-ov-file#development

That's what I was referring to with needing the plugin installed in a poetry installation.

Apart from that, currently one of the tests, https://github.com/spoorn/poeblix/blob/main/test/test_walkthrough.py#L10 , fails with python 3.11 (in upstream, not related to nixpkgs).

I deactivated the tests in the initial PR as some of the other packaged poetry plugins also have them deactivated (due to other reasons). But I understand that this is not optimal, and if you prefer not having more plugins added without proper tests, then it might be better to go ahead with the revert. Please let me know.

Thank you for taking the time to look deeper into this.
