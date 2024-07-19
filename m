From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-openai: init at 0.1.17
Date: Fri, 19 Jul 2024 08:10:43 +0000
Message-ID: <328207.rc1683988225@nixpkgs.nixlore.dev>
In-Reply-To: <328207.rc1683984492@nixpkgs.nixlore.dev>
References: <328207@nixpkgs.nixlore.dev> <328207.rc1683984492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328207#discussion_r1683988225
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
> @@ -89,6 +86,12 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  disabledTests = lib.optionals stdenv.isDarwin [
> +    # Langchain-core the following tests due to the test comparing execution time with magic values.
> +    "test_queue_for_streaming_via_sync_call"
> +    "test_same_event_loop"
> +  ];
> +

As you don't really mind, I can take care of that during the next PR for adding `langchain` stuff.
