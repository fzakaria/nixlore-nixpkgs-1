From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Mon, 19 Aug 2024 21:55:08 +0000
Message-ID: <334715.rc1722391678@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1722391678
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
> @@ -86,15 +89,22 @@ buildPythonPackage rec {
> [...]
> +      "test_queue_for_streaming_via_sync_call"
> +      "test_same_event_loop"
> +      # Comparisons with magic numbers
> +      "test_rate_limit_ainvoke"
> +      "test_rate_limit_astream"
> +      # Flaky
> +      "test_rate_limit_invoke"
> +      "test_rate_limit_stream"

```suggestion
      "test_map_stream"
      # Compares with machine-specific timings
      "test_rate_limit_invoke"
      "test_rate_limit_stream"
    ]
    ++ lib.optionals stdenv.isDarwin [
      # Langchain-core the following tests due to the test comparing execution time with magic values.
      "test_queue_for_streaming_via_sync_call"
      "test_same_event_loop"
      # Comparisons with magic numbers
      "test_rate_limit_ainvoke"
      "test_rate_limit_astream"
```
