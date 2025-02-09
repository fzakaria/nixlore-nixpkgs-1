From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-modules.battery_notes: init at 2.8.3
Date: Sun, 09 Feb 2025 09:24:57 +0000
Message-ID: <380571.c2646143551@nixpkgs.nixlore.dev>
In-Reply-To: <380571@nixpkgs.nixlore.dev>
References: <380571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380571#issuecomment-2646143551
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a formatting fixup.

This fails for me with:

```
Traceback (most recent call last):
  File "/nix/store/x9222s87a0g16n873rpmrickw39zalh9-homeassistant-2025.1.2/lib/python3.13/site-packages/homeassistant/setup.py", line 416, in _async_setup_component
    result = await task
             ^^^^^^^^^^
  File "/var/lib/hass/custom_components/battery_notes/__init__.py", line 134, in async_setup
    await library_updater.get_library_updates(dt_util.utcnow())
  File "/var/lib/hass/custom_components/battery_notes/library_updater.py", line 102, in get_library_updates
    await self.hass.async_add_executor_job(
        _update_library_json, json_path, content
    )
  File "/nix/store/29a6wlyr860xg3i9n3pzavrlggmyxzkr-python3-3.13.1/lib/python3.13/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/var/lib/hass/custom_components/battery_notes/library_updater.py", line 87, in _update_library_json
    with open(library_file, mode="w", encoding="utf-8") as file:
         ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x9222s87a0g16n873rpmrickw39zalh9-homeassistant-2025.1.2/lib/python3.13/site-packages/homeassistant/util/loop.py", line 200, in protected_loop_func
    return func(*args, **kwargs)
OSError: [Errno 30] Read-only file system: '/var/lib/hass/custom_components/battery_notes/data/library.json'
```

Which I don't know how to fix properly. If someone wants to help here, more than welcome!
