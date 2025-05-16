From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: build in release mode
Date: Fri, 16 May 2025 20:54:23 +0000
Message-ID: <407667.c2887659613@nixpkgs.nixlore.dev>
In-Reply-To: <407667@nixpkgs.nixlore.dev>
References: <407667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407667#issuecomment-2887659613
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glancing at loupe, gnome-tour, gnome-podcasts, gnome-robots,
gnome-decoder, the more common approach seems to be for a project to
decide cargo options based on `get_option('profile')` & exposing that
to meson_options.txt.

i'm actually kinda neutral as to the two approaches. i'll look more
into it over the weekend & open some PR upstream with something that
lets us drop the 'mesonBuildType = "release"' here though.

On Fri, May 16 2025 at 01:31:34 PM -07:00:00, Jan Tojnar
***@***.***> wrote:
> ***@***.**** approved this pull request.
>
> In pkgs/by-name/gn/gnome-user-share/package.nix
> <https://github.com/NixOS/nixpkgs/pull/407667#discussion_r2093642209>:
>
> > @@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dmodules_path=${apacheHttpd}/modules"
>      "-Dsystemduserunitdir=${placeholder "out"}/etc/systemd/user"
>    ];
> +  mesonBuildType = "release";
> Hmm, I guess, ideally, cargo would also have plain profile and the
> build script would detect buildtype=plain and then call cargo build
> --plain, leaving the rustc optimization-related build flags entirely
> up to stdenv.
>
> <https://github.com/GNOME/gnome-user-share/blob/a31d3ca987ed80e223a4003d49063ffdb91a1b17/src/meson.build#L20>
>
> But I suppose, switching to release is fine, as there is no C code
> built by Meson in the project, that would be affected.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/407667#pullrequestreview-2847570410>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AZOEHODKCFNCLR4XUEGUM2T26ZDKNAVCNFSM6AAAAAB5JE3HSSVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDQNBXGU3TANBRGA>.
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
