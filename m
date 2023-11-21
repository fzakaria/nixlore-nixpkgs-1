From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Tue, 21 Nov 2023 09:36:40 +0000
Message-ID: <267693.c1820554811@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1820554811
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ❯ stat /run/wpa_supplicant/
> > Access: (0750/drwxr-x---)  Uid: (    0/    root)   Gid: (    1/   wheel)
>
> So to summarize, this is the issue. I would not expect that directory to have the mode `750` when I specify `RuntimeDirectoryMode = "700"`, correct?

Oh indeed!  I had missed the `RuntimeDirectoryMode` line.
This may be the supplicant changing the directory's mode (and owning group, potentially) when `ctrl_interface` and `ctrl_interface_group` are set; the documentation in `wpa_supplicant.conf.example` is somewhat vague on that point.  >_>'

In the module as it currently is, this is necessary for `userControlled` to function properly, but I can see a couple of options moving forwards:
- As proposed previously, either putting the control interface or config file in a different folder, or generating the config file with appropriate permissions;
  the latter could be achieved by either setting `umask` in the script, or `serviceConfig.UMask`; I didn't initially propose the latter, as I wasn't sure offhand whether the service creates other files, whose permissions would be affected... like the control socket  ^^'
- *Maybe* dropping the `ctrl_interface_group` setting in `wpa_supplicant.conf`, and setting the permissions on the runtime dir. from the NixOS module;
  unfortunately, `systemd.exec(5)` does not seem to list a `RuntimeDirectoryGroup` setting (or something similar) so that would also be somewhat annoying to do.
