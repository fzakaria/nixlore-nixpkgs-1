From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 18:19:08 +0000
Message-ID: <409441.c2898842953@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2898842953
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does running the following command start `cosmic-screenshot` for you?
> 
> ```
> PYTHONPATH="$(nix eval --raw nixpkgs#python312Packages.dbus-python.outPath)/lib/python3.12/site-packages":$PYTHONPATH python3 -c 'import dbus; bus = dbus.SessionBus(); portal = bus.get_object("org.freedesktop.portal.Desktop", "/org/freedesktop/portal/desktop"); screenshot = dbus.Interface(portal, "org.freedesktop.portal.Screenshot"); options = { "handle_token": "test_token", "interactive": True }; result = screenshot.Screenshot("", options); print(f"Request path: {result}");'
> ```

Yes, and it has the same behavior, it works until I select the Window mode
