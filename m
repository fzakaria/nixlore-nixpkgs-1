From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Thu, 24 Jul 2025 20:56:08 +0000
Message-ID: <385193.c3114917299@nixpkgs.nixlore.dev>
In-Reply-To: <385193@nixpkgs.nixlore.dev>
References: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193#issuecomment-3114917299
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netbox-documets is working like this for unstable right now:
```nix
            (ps.netbox-documents.overridePythonAttrs (previous: {
              # https://github.com/NixOS/nixpkgs/pull/413944
              version = "0.7.3";
              src = previous.src.override {
                tag = "v0.7.3";
                hash = "sha256-lEbD+NuLyHXnXjGBdceE8RYhmoKEccRB4rKuxknjZL4=";
              };
              dependencies = [
                (ps.drf-extra-fields.overridePythonAttrs (_previous: {
                  disabledTests = [
                    "test_create"
                    "test_create_with_base64_prefix"
                    "test_create_with_webp_image"
                    "test_remove_with_empty_string"
                    "test_read_source_with_context"
                  ];
                }))
              ];
            }))
```
