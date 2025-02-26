From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Wed, 26 Feb 2025 13:17:53 +0000
Message-ID: <385193.c2684935100@nixpkgs.nixlore.dev>
In-Reply-To: <385193@nixpkgs.nixlore.dev>
References: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193#issuecomment-2684935100
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're also right on documents. Try:
```nix
(netbox-documents.overridePythonAttrs {
  dependencies = [
    (drf-extra-fields.overridePythonAttrs (previous: {
      dependencies = previous.dependencies ++ [ pytz ];
      disabledTests = [
        "test_create"
        "test_create_with_base64_prefix"
        "test_create_with_webp_image"
        "test_remove_with_empty_string"
      ];
    }))
  ];
})
```
