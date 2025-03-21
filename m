From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Fri, 21 Mar 2025 12:13:06 +0000
Message-ID: <388939.rc2007462750@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2007462750
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +a credential for Postal itself, put the credential key in your
> +`SMTP_PASSWORD` environment variable, and ensure your
> +[`services.postal.settings.smtp`](#opt-services.postal.settings) are correct.
> +
> +You can now test sending mail from the CLI:
> +
> +```sh
> +su postal -c "postal test-app-smtp you@example.com"

```suggestion
sudo -u postal postal test-app-smtp you@example.com
```

But we should probably include this in the wrapper, setting the user if we aren't that user. Look at the nextcloud module for example. Another alternativ would be a systemd-run based wrapper, this would also simplify the wrapper somewhat as we can reuse some of the systemd unit options.
