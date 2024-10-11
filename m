From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elastic-transport: disable async httpbin test
Date: Fri, 11 Oct 2024 00:46:29 +0000
Message-ID: <346989.rc1796276714@nixpkgs.nixlore.dev>
In-Reply-To: <346989.rc1791452183@nixpkgs.nixlore.dev>
References: <346989@nixpkgs.nixlore.dev> <346989.rc1791452183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346989#discussion_r1796276714
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
> @@ -77,6 +77,7 @@ buildPythonPackage rec {
>      "test_debug_logging_no_body"
>      "test_httpbin"
>      "test_sniffed_nodes_added_to_pool"
> +    "test_async_transport_httpbin"

This test accesses `httpbin.org` on the network, which isn’t okay and would break if Hydra had the sandbox enabled. We already disable `test_httpbin`, which is the synchronous version of the test.
