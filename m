From: "almino" <almino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Can't write to `config` or `apps` directory
Date: Tue, 13 May 2025 18:01:46 +0000
Message-ID: <403785.c2877486952@nixpkgs.nixlore.dev>
In-Reply-To: <403785@nixpkgs.nixlore.dev>
References: <403785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403785#issuecomment-2877486952
X-GitHub-Login: almino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, it provided me an useful error message:
```
systemd[1]: Starting nextcloud-setup.service...
nextcloud-setup-start[305283]: /export/1tb/Nextcloud/config is not owned by user 'nextcloud'!
nextcloud-setup-start[305283]: Please check the logs via 'journalctl -u systemd-tmpfiles-setup'
nextcloud-setup-start[305283]: and make sure there are no unsafe path transitions.
nextcloud-setup-start[305283]: (https://nixos.org/manual/nixos/stable/#module-services-nextcloud-pitfalls-during-upgrade)
systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
systemd[1]: Failed to start nextcloud-setup.service.
```

The link provided above, told me that
> `systemd-tmpfiles` will refuse to do so if it detects an unsafe path transition, i.e. creating files/directories within a directory that is neither owned by `root` nor by `nextcloud`.

So, the problem was: /export is owned by `nobody` (because NFS best pratices told me so. And /export/1tb was owned by me because I want to peek the existing files stored there, including music and video.

```nix
  fileSystems."/var/lib/nextcloud/data" = {
    device = "/export/1tb/NextCloud/data";
    options = [ "bind" ];
  };
```

The above code restored access to all my Nextcloud files. Although, I lost all my apps. I have to reinstall them.
