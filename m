From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Tue, 15 Apr 2025 16:25:28 +0000
Message-ID: <360897.c2806746562@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-2806746562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgdata` is only used by `gvfsd-google` daemon which is a leaf program so it will not make anything crash. Likewise, other changes will not affect it since the only other libraries it links are [libgoa](https://gitlab.gnome.org/GNOME/gvfs/-/blob/6d14d850e99a3addf5b2641b7df9475f96bb396b/daemon/meson.build#L386) (which only links glib) and [libgvfsdaemon](https://gitlab.gnome.org/GNOME/gvfs/-/blob/6d14d850e99a3addf5b2641b7df9475f96bb396b/daemon/meson.build#L594) (which links [few other](https://gitlab.gnome.org/GNOME/gvfs/-/blob/6d14d850e99a3addf5b2641b7df9475f96bb396b/daemon/meson.build#L99-123) [safe libraries](https://gitlab.gnome.org/GNOME/gvfs/-/blob/6d14d850e99a3addf5b2641b7df9475f96bb396b/common/meson.build#L25-48)).
