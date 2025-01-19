From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Sun, 19 Jan 2025 22:09:54 +0000
Message-ID: <375029.c2601040733@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#issuecomment-2601040733
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is not the `file` backend just meant for Flatpak? It looks like it will use a [single path](https://gitlab.gnome.org/GNOME/libsecret/-/blob/ae00f7726c60ff319e3cbd83455c5c80b06bc480/libsecret/secret-file-backend.c#L78-81) so that would conflict if multiple different programs used it. The [docs](https://gitlab.gnome.org/GNOME/libsecret/-/merge_requests/146) also seem to say that it is bound to the secrets portal. That would explain why it is [disabled by default](https://gitlab.gnome.org/GNOME/libsecret/-/blob/ae00f7726c60ff319e3cbd83455c5c80b06bc480/meson_options.txt#L9).

Looking at `secret-file-backend.c`, I believe that the TPM is only used if libsecret detects that it is not sandboxed (where it would rely on the Secret portal) and would otherwise fail: <https://gitlab.gnome.org/GNOME/libsecret/-/blob/ae00f7726c60ff319e3cbd83455c5c80b06bc480/libsecret/secret-file-backend.c#L596>

When writing to the file, libsecret relies on `g_file_replace_contents_bytes_async()` which attempts to modify the file atomically. I am unfamiliar with the semantics of the `GFile` interface, but I suspect that this permits concurrent access by multiple processes.

My personal motivation for this change is that I have a well‐working setup for password management, but no provider for the D-Bus Secrets Service. Some applications however use libsecret to store authentication tokens, and running gnome-keyring or KDE wallet for these would be overkill. Both also lack support for binding secrets to a TPM, which I find particularly useful for impermanent secrets like authentication tokens. I could hack a solution with [secretsd](https://github.com/grawity/secretsd) or wait for [oo7](https://github.com/bilelmoussaoui/oo7) to be mature enough, but why not just use the existing TPM support in libsecret?
