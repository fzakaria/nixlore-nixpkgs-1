From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Tue, 10 Jun 2025 18:16:39 +0000
Message-ID: <376541.rc2138519733@nixpkgs.nixlore.dev>
In-Reply-To: <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2138519733
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    # we need to patch JUCE itself to enable jack MIDI support
> +    # please https://github.com/juce-framework/JUCE/issues/952
> +    # TODO: remove when juce updates :D
> +    substituteInPlace modules/juce/modules/juce_audio_devices/native/juce_Midi_linux.cpp \
> +    --replace-fail "port = client.createPort (portName, forInput, false);" "port = client.createPort (portName, forInput, true);"
> +  '';
> +
> +  cmakeBuildType = "Release";

```suggestion
```
That is default.
