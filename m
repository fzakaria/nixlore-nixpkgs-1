From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wealthfolio
Date: Wed, 25 Sep 2024 20:22:43 +0000
Message-ID: <341027.c2375180384@nixpkgs.nixlore.dev>
In-Reply-To: <341027@nixpkgs.nixlore.dev>
References: <341027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341027#issuecomment-2375180384
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for starting this!

Getting a similar GUI result without the error, just a popup window to upgrade, and then an empty GUI with nothing useful in the file menu:

![image](https://github.com/user-attachments/assets/7d6d732e-e787-4091-9dcb-335c4dd2ff9e)

and the following output on stderr:

```
** (wealthfolio:3455679): WARNING **: 21:20:11.309: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
Could not determine the accessibility bus address
src/nv_gbm.c:288: GBM-DRV error (nv_gbm_create_device_native): nv_common_gbm_create_device failed (ret=-1)
```

`strace`d it briefly and it was repeatedly trying to access the X server, not realy sure if intended or failing.

Guess we need to figure out how to put Tauri apps into debug mode!
