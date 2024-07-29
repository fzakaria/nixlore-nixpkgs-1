From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with ALSA when enabled via PipeWire
Date: Mon, 29 Jul 2024 04:12:01 +0000
Message-ID: <330606.c2254906218@nixpkgs.nixlore.dev>
In-Reply-To: <330606@nixpkgs.nixlore.dev>
References: <330606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330606#issuecomment-2254906218
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me the logical thing to do would be to add an option for pipewire `services.pipewire.alsa.enablePersistence` which would enable the `hardware.alsa.enablePersistence` option, and have the default set to `true`, since anyone enabling `alsa` through pipewire would expect the behaviour that `enablePersistence` provides, now that `sound.enable` is deprecated. The error when building that states `sound.enable` no longer does anything is also misleading and could be updated, since that module enabled `alsa-utils` and `services.alsa-store` as stated in the discourse issue.
