From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Fri, 05 Apr 2024 15:15:36 +0000
Message-ID: <301771.rc1553844130@nixpkgs.nixlore.dev>
In-Reply-To: <301771.rc1553430790@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev> <301771.rc1553430790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#discussion_r1553844130
X-GitHub-Login: ambroisie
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

Writing your own `wait_for_failed_unit` (based on `wait_for_unit`) should work well enough?
