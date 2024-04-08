From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Mon, 08 Apr 2024 09:47:59 +0000
Message-ID: <301771.rc1555540179@nixpkgs.nixlore.dev>
In-Reply-To: <301771.rc1553430790@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev> <301771.rc1553430790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#discussion_r1555540179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -85,5 +91,13 @@ import ./make-test-python.nix ({ lib, ... }: {
>      simple.send_monitor_command("quit")
>      simple.wait_for_shutdown()
>      test_paperless(postgres)
> +    postgres.send_monitor_command("quit")
> +    postgres.wait_for_shutdown()
> +
> +    with subtest("When directory creation is disabled, the service should fail to start"):
> +        noCreateDirs.sleep(10)

Just add it to the helpers, if it works universally, it might be helpful for others, too.
