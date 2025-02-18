From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Tue, 18 Feb 2025 16:52:45 +0000
Message-ID: <271442.c2666290105@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2666290105
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, the `-L` flag doesn't seem to be defined in this version/build of squeezelite (I get `Option error: -L` in the journal).

Here is the full journal output (with only `squeezelite-pulse -l` set in `ExecStartPre`):
```
Feb 18 17:48:02 adynamia systemd[1]: Starting Software Squeezebox emulator...
Feb 18 17:48:02 adynamia squeezelite-pulse[251541]: Failed to create secure directory (//.config/pulse): No such file or directory
Feb 18 17:48:02 adynamia squeezelite-pulse[251541]: Failed to load cookie file from cookie: No such file or directory
Feb 18 17:48:02 adynamia systemd[1]: Started Software Squeezebox emulator.
Feb 18 17:48:02 adynamia squeezelite-pulse[251556]: Failed to create secure directory (//.config/pulse): No such file or directory
Feb 18 17:48:02 adynamia squeezelite-pulse[251556]: Failed to load cookie file from cookie: No such file or directory
Feb 18 17:48:02 adynamia systemd[1]: squeezelite.service: Main process exited, code=exited, status=1/FAILURE
Feb 18 17:48:02 adynamia systemd[1]: squeezelite.service: Failed with result 'exit-code'.
```

For the record, I'm using this in my configuration:
```nix
  systemd.services.squeezelite.serviceConfig = {
    SupplementaryGroups = lib.mkForce [
      "audio"
      "pulse-access"
    ];
    ExecStartPre = [
      # print available interfaces
      "${pkgs.squeezelite-pulse}/bin/squeezelite-pulse -l"
      # and controls
      # "${pkgs.squeezelite-pulse}/bin/squeezelite-pulse -L"
    ];
  };

```
