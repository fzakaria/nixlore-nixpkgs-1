From: "HanEmile" <HanEmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: error loading secret permission denied
Date: Tue, 16 Jul 2024 21:08:31 +0000
Message-ID: <325374.c2231831959@nixpkgs.nixlore.dev>
In-Reply-To: <325374@nixpkgs.nixlore.dev>
References: <325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325374#issuecomment-2231831959
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the following in the meantime:

```
	# set the permissions for the secrets...
	age.secrets = {
		# ... passwed via environment vars
		authelia_session_secret.owner = "authelia-main";
		authelia_session_secret.group = "authelia-main";
		authelia_mail_password.owner = "authelia-main";
		authelia_mail_password.group = "authelia-main";

		# ... passed via the services.authelia.instances.main.secrets attribute
		authelia_storage_encryption_key.owner = "authelia-main";
		authelia_storage_encryption_key.group = "authelia-main";
		authelia_jwt_secret.owner = "authelia-main";
		authelia_jwt_secret.group = "authelia-main";
		authelia_oidc_issuer_private_key.owner = "authelia-main";
		authelia_oidc_issuer_private_key.group = "authelia-main";
		authelia_oidc_hmac_secret.owner = "authelia-main";
		authelia_oidc_hmac_secret.group = "authelia-main";
	};
```
