From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Sun, 19 Jan 2025 21:33:30 +0000
Message-ID: <375029.c2601029699@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2601029699
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is not the `file` backend just meant for Flatpak? It looks like it will use a [single path](https://gitlab.gnome.org/GNOME/libsecret/-/blob/ae00f7726c60ff319e3cbd83455c5c80b06bc480/libsecret/secret-file-backend.c#L78-81) so that would conflict if multiple different programs used it. The [docs](https://gitlab.gnome.org/GNOME/libsecret/-/merge_requests/146) also seem to say that it is bound to the secrets portal. That would explain why it is [disabled by default](https://gitlab.gnome.org/GNOME/libsecret/-/blob/ae00f7726c60ff319e3cbd83455c5c80b06bc480/meson_options.txt#L9).
