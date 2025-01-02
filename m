From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipe-viewer 0.5.3 error: /bin/mpv: No such file or directory
Date: Thu, 02 Jan 2025 22:17:52 +0000
Message-ID: <370319.c2568450135@nixpkgs.nixlore.dev>
In-Reply-To: <370319@nixpkgs.nixlore.dev>
References: <370319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370319#issuecomment-2568450135
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that currently the `pipe-pviewer` build/install doesn't properly update the `pipe-viewer.conf` configuration file to update the current `mpv` command path for some reason. The `/bin/mpv: No such file or directory` described above seems to point to an older version of mpv built/installed on a previous NixOS build generation and no longer in use.

To workround it I had to manually find the current `mpv` command path and update the respective entry on the `pipe-viewer` configuration file: `~/.config/pipe-viewer/pipe-viewer.conf`.

1. Find the current `mpv` command path:
```
$ readlink $( whereis mpv )
/nix/store/m4gk6wrp4xs5wf86pnpfakd9fbwnb2rq-mpv-with-scripts-0.39.0/bin/mpv
```

2. Edit the `~/.config/pipe-viewer/pipe-viewer.conf` file and update the `mpv` video player command path line. Search for the `video_players` option for `mpv` and update it with the current `mpv` command path:
```
video_players                 => {
                                     mpv => {
                                       arg => "--really-quiet --force-media-title=*TITLE* --no-ytdl *VIDEO*",
                                       audio => "--audio-file=*AUDIO*",
                                       cmd => "/nix/store/m4gk6wrp4xs5wf86pnpfakd9fbwnb2rq-mpv-with-scripts-0.39.0/bin/mpv",
(...)
```

3. Run `pipe-viewer` and try to play any video. Should work fine now.

Done! But this is a workaround. This should be taken care of by the build/install process and do not require any manual configuration IMO.
