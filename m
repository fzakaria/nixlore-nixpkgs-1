From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Wed, 19 Mar 2025 03:07:43 +0000
Message-ID: <388953.rc2002335689@nixpkgs.nixlore.dev>
In-Reply-To: <388953.rc2001498565@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.rc2001498565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2002335689
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
> @@ -114,24 +124,27 @@ import ../../make-test-python.nix (
> [...]
>          assert "server: h2o" in tls_hello_world_head
>          assert "content-type: text/x-rst" in tls_hello_world_head
>  
> -        tls_hello_world_body = server.succeed("curl -v --http2 --tlsv1.3 --compressed --fail-with-body 'https://${domain.TLS}:${builtins.toString port.TLS}/hello_world.rst'")
> -        assert "${sawatdi_chao_lok}" in tls_hello_world_body
> +        assert "${sawatdi_chao_lok}" in server.succeed("curl -v --http2 --tlsv1.3 --compressed --fail-with-body 'https://${domain.TLS}:${builtins.toString port.TLS}/hello_world.rst'")
> +
> +        quic_hello_world_head = server.succeed("curl -v --head --compressed --http3-only --fail-with-body 'https://${domain.TLS}:${builtins.toString port.TLS}/hello_world.rst'").lower()

It can be, but I decline; I like being explicit with my built-ins that are not `import`.
