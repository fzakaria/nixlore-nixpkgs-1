From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socalabs-papu: init at 1.2.0
Date: Tue, 10 Jun 2025 18:20:26 +0000
Message-ID: <376524.rc2138525747@nixpkgs.nixlore.dev>
In-Reply-To: <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
References: <376524@nixpkgs.nixlore.dev> <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376524#discussion_r2138525747
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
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
