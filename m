From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] smassh: 3.1.4 -> 3.1.6
Date: Tue, 01 Oct 2024 03:13:07 +0000
Message-ID: <345631.c2384694800@nixpkgs.nixlore.dev>
In-Reply-To: <345631@nixpkgs.nixlore.dev>
References: <345631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345631#issuecomment-2384694800
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @khaneliman, The dooit PR had some tests issue right due to textual version mismatch? Instead of pinning textual version, I can update the repo instead

dooit and smassh both got broken at runtime with the textual 81 update. 

```bash
File "/nix/store/y40ddcl2k6d5lqsdhh14d9xylqy16ayf-python3.11-textual-0.81.0/lib/python3.11/site-packages/textual/message_pump.py", line 109, in __new__
    class_obj = super().__new__(cls, name, bases, class_dict, **kwargs)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y40ddcl2k6d5lqsdhh14d9xylqy16ayf-python3.11-textual-0.81.0/lib/python3.11/site-packages/textual/app.py", line 785, in __init_subclass__
    raise ValueError(
ValueError: SCREENS should contain a Screen type or callable, not an instance (got instance of MainScreen for 'main')
```
