From: "satabin" <satabin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.waveform: fix data directory
Date: Thu, 08 Feb 2024 21:19:33 +0000
Message-ID: <287312.c1934949853@nixpkgs.nixlore.dev>
In-Reply-To: <287312@nixpkgs.nixlore.dev>
References: <287312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287312#issuecomment-1934949853
X-GitHub-Login: satabin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan Since you packaged it originally, could you have a quick look at it, please :pray:?
OBS logs, that locales cannot be loaded without this change, and following errors are logged in the log file:
```
effect_setval_inline: invalid param
No vertex shader specified
device_draw (GL) failed
```

It looks like the data are not located where they should be. The proposed change fixed it for me and makes the output more similar to other installed plugins.
