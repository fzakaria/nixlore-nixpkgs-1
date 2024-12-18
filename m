From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxide-rs: init at 0.9.0+20241204.0.0
Date: Wed, 18 Dec 2024 18:58:24 +0000
Message-ID: <366077.c2552056214@nixpkgs.nixlore.dev>
In-Reply-To: <366077@nixpkgs.nixlore.dev>
References: <366077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366077#issuecomment-2552056214
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming against the oxide cluster that this build of the cli working as intended:
```
$ oxide auth login --host <URL> --no-browser
...
$ oxide ping
WARNING: 644 permissions on "/home/user/.config/oxide/credentials.toml" may allow other users to access your login credentials.
{
  "status": "ok"
}
$ oxide instance list --project nix1
WARNING: 644 permissions on "/home/user/.config/oxide/credentials.toml" may allow other users to access your login credentials.
[
  {
    "auto_restart_cooldown_expiration": "2024-12-17T21:18:09.703666Z",
    "auto_restart_enabled": true,
    "description": "my first vm",
    "hostname": "deb1",
    "id": "629aa50c-535f-4804-b418-7b9ecfcc2f7f",
    "memory": 4294967296,
    "name": "deb1",
    "ncpus": 2,
    "project_id": "7babcb46-6c06-4148-8a69-407397f86585",
    "run_state": "running",
    "time_created": "2024-10-17T06:26:56.678584Z",
    "time_last_auto_restarted": "2024-12-17T20:18:09.703666Z",
    "time_modified": "2024-10-17T06:26:56.678584Z",
    "time_run_state_updated": "2024-12-17T20:18:21.259470Z"
  }
]
```
