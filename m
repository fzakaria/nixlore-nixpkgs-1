From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Tue, 18 Mar 2025 16:44:35 +0000
Message-ID: <388953.rc2001499062@nixpkgs.nixlore.dev>
In-Reply-To: <388953.patch.75545814743d@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.patch.75545814743d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2001499062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
> @@ -114,24 +124,27 @@ import ../../make-test-python.nix (
> [...]
> +
> +        assert "${sawatdi_chao_lok}" in server.succeed("curl -v --http3-only --compressed --fail-with-body 'https://${domain.TLS}:${builtins.toString port.TLS}/hello_world.rst'")
>  
> -        tls_hello_world_head_redirected = server.succeed("curl -v --head --fail-with-body 'http://${domain.TLS}:${builtins.toString port.HTTP}/hello_world.rst'").lower()
> -        assert "redirected" in tls_hello_world_head_redirected
> +        assert "redirected" in server.succeed("curl -v --head --fail-with-body 'http://${domain.TLS}:${builtins.toString port.HTTP}/hello_world.rst'").lower()
>  
>          server.fail("curl --location --max-redirs 0 'http://${domain.TLS}:${builtins.toString port.HTTP}/hello_world.rst'")

```suggestion
        assert "redirected" in server.succeed("curl -v --head --fail-with-body 'http://${domain.TLS}:${toString port.HTTP}/hello_world.rst'").lower()

        server.fail("curl --location --max-redirs 0 'http://${domain.TLS}:${toString port.HTTP}/hello_world.rst'")
```
