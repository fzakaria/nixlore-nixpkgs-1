From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:12:26 +0000
Message-ID: <264593.rc1378933272@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378286844@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378286844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378933272
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ntpd-rs.nix b/nixos/tests/ntpd-rs.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ fpletz ];
> +  };
> +
> +  nodes = {
> +    client = {
> +      services.ntpd-rs = {

Yes, the client will query the time from the server. Unfortunately it can't be fully tested because the stratums match and the server cannot reach upstream NTP servers. So this test only checks if both come up with this configuration.
