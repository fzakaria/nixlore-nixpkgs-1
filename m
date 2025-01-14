From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejabberd: fix mod_matrix_gw
Date: Tue, 14 Jan 2025 21:13:34 +0000
Message-ID: <373257.rc1915605552@nixpkgs.nixlore.dev>
In-Reply-To: <373257.rc1912618618@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev> <373257.rc1912618618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257#discussion_r1915605552
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
> @@ -291,6 +305,8 @@ import ../make-test-python.nix (
>  
>          assert "status: started" in server.succeed(ejabberd_prefix + "status")
>  
> +        server.succeed("curl https://matrix.example.com:8448/_matrix/key/v2/server >&2")

I got an certificate error when I curl `@HOST@`. Anyway it doesn't really matter as long as it serves the purpose
