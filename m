From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with ALSA when enabled via PipeWire
Date: Tue, 30 Jul 2024 00:24:36 +0000
Message-ID: <330606.c2257237388@nixpkgs.nixlore.dev>
In-Reply-To: <330606@nixpkgs.nixlore.dev>
References: <330606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330606#issuecomment-2257237388
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to me the logical thing to do would be to add an option for pipewire `services.pipewire.alsa.enablePersistence` which would enable the `hardware.alsa.enablePersistence` option, and have the default set to `true`, since anyone enabling `alsa` through pipewire would expect the behaviour that `enablePersistence` provides, now that `sound.enable` is deprecated. The error when building that states `sound.enable` no longer does anything is also misleading and could be updated, since that module enabled `alsa-utils` and `services.alsa-store` as stated in the discourse issue.

I think this type of thing is prone to cause a lot of confusion by having the same option aliased in different places.

+1 on the overall issue though. Even the old sound.enable was insufficiently documented and a lot of conflicting info around it existed, such as needing to set it to false to make pipewire/pulseaudio work. 

EDIT: On a slightly different note, I was under the impression that PipeWire had a sound state saving mechanism that clashed with ALSA's. Is that not the case?
