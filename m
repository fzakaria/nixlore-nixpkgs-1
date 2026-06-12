From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:22:44 +0000
Message-ID: <530353.rc3406730966@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406730966
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612232244.dcFkMyFYQcpCkOuejqLFYeiw1K_AJA4EAKfnBg3W-uI@z>

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cffi
> +    pipewire.jack
> +  ];
> +
> +  # Patch in the absolute path to PipeWire's libjack shim directly so JACK calls are routed to PipeWire.
> +  postPatch = ''
> +    substituteInPlace src/jack.py \
> +      --replace "_libname = _find_library('jack')" "_libname = '${pipewire.jack}/lib/libjack.so'"

plain `--replace` is deprecated, and you should use `--replace-{warn,fail,quiet}`

```suggestion
      --replace-fail "_libname = _find_library('jack')" "_libname = '${pipewire.jack}/lib/libjack.so'"
```
