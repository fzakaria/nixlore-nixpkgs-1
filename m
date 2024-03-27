From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 19:55:05 +0000
Message-ID: <296718.rc1541942863@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540189810@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540189810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541942863
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +          logging = {
> +            min_level = "info";
> +            writers = singleton {
> +              type = "stdout";
> +              format = "pretty-colored";
> +              time_format = " ";
> +            };
> +          };

What do you think about these options:
```
                # Enable encryption by default to make the bridge more secure
                encryption = {
                  allow = true;
                  default = true;

                  # Recommended options from mautrix documentation
                  # for additional security.
                  delete_keys = {
                    dont_store_outbound = true;
                    ratchet_on_decrypt = true;
                    delete_fully_used_on_decrypt = true;
                    delete_prev_on_new_session = true;
                    delete_on_device_delete = true;
                    periodically_delete_expired = true;
                    delete_outdated_inbound = true;
                  };

                  verification_levels = {
                    receive = "cross-signed-tofu";
                    send = "cross-signed-tofu";
                    share = "cross-signed-tofu";
                  };
                };

```

The delete keys are recommended for additional security https://docs.mau.fi/bridges/general/end-to-bridge-encryption.html
