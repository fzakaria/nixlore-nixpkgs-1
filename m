From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/open-webui: fix opensearch
Date: Mon, 30 Sep 2024 15:12:22 +0000
Message-ID: <345529.rc1781324502@nixpkgs.nixlore.dev>
In-Reply-To: <345529.patch.83b1350904d3@nixpkgs.nixlore.dev>
References: <345529@nixpkgs.nixlore.dev> <345529.patch.83b1350904d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345529#discussion_r1781324502
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/open-webui.nix b/nixos/tests/open-webui.nix
> @@ -18,6 +18,8 @@ in
>            environment = {
>              # Requires network connection
>              RAG_EMBEDDING_MODEL = "";
> +
> +            WEBUI_URL = "http://localhost:${mainPort}";

adding this in the test is not ideal, because it overrides the default value

but i didn't found another way while keeping `RAG_EMBEDDING_MODEL`
