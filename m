From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejabberd: fix mod_matrix_gw
Date: Mon, 13 Jan 2025 02:58:34 +0000
Message-ID: <373257.rc1912618618@nixpkgs.nixlore.dev>
In-Reply-To: <373257.patch.82daa4a2a5af@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev> <373257.patch.82daa4a2a5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257#discussion_r1912618618
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
> @@ -291,6 +305,8 @@ import ../make-test-python.nix (
>  
>          assert "status: started" in server.succeed(ejabberd_prefix + "status")
>  
> +        server.succeed("curl https://matrix.example.com:8448/_matrix/key/v2/server >&2")

I might be reading the docs wrong, but I think `matrix.@HOST@` is just virtual… meaning you would query `example.com:8448` with the default resolution. …But I also have the `SRV` DNS records on my domain.
