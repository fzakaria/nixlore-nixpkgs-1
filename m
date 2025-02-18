From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Tue, 18 Feb 2025 15:27:29 +0000
Message-ID: <271442.c2666050401@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2666050401
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we ever really solved this, or at least properly documented it, so I'm reopening.

> In case it can be of any use, here is squeezelite-pulse's output when I get it to list audio devices:

This output doesn't help too much, because it's running the command as your user. You could try adding to the service to see what the service user gets;

```nix
serviceConfig.ExecStartPre = [
  # print available interfaces
  "${lib.getExe cfg.package} -l"
  # and controls
  "${lib.getExe cfg.package} -L"
];
```
