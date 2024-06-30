From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita: No LADSPA plugins were found!
Date: Sun, 30 Jun 2024 00:16:45 +0000
Message-ID: <306410.c2198382384@nixpkgs.nixlore.dev>
In-Reply-To: <306410@nixpkgs.nixlore.dev>
References: <306410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306410#issuecomment-2198382384
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this issue's a Krita bug, as I'm fairly sure this doesn't happen on other Linux distributions.

Do you know which distribution build krita from source and have audio working? It looks like Arch Linux also have this issue https://krita-artists.org/t/krita-audio-crash-falling-back-to-audio-less-playback/80583

There seems to be 2 issues

1. mlt framework assumes ladspa will be available under `/usr/local/lib/ladspa:/usr/lib/ladspa:/usr/lib64/ladspa` https://github.com/mltframework/mlt/blob/49fcfd398dae1407cab62c04d4d9e8b950c6712d/src/modules/jackrack/plugin_mgr.c#L247 when env variable is not set, nix should probably patch this, otherwise all downstream dependency will need extra env var
2. Krita audio still doesn't work after setting proper `MLT_*`. As Arch Linux also have this issue, maybe it is a krita bug

Relevant appimage hack in krita codebase: https://github.com/KDE/krita/blob/bd48a0a2c871802cc6bbd7abf991e7d592708031/krita/main.cc#L341-L351
