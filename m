From: "iwt-dennyschaefer" <iwt-dennyschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: tokio-runtime-worker overflowed its stack
Date: Tue, 19 Aug 2025 11:21:45 +0000
Message-ID: <402923.c3200342527@nixpkgs.nixlore.dev>
In-Reply-To: <402923@nixpkgs.nixlore.dev>
References: <402923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402923#issuecomment-3200342527
X-GitHub-Login: iwt-dennyschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello 👋🏻 

I'm having the same issue 🙄 

```
❯ systemctl  status --user warp-taskbar
○ warp-taskbar.service - Cloudflare Zero Trust Client Taskbar
     Loaded: loaded (/run/current-system/sw/share/systemd/user/warp-taskbar.service; linked-runtime; preset: ignored)
     Active: inactive (dead)
```

Interesting I might have messed up something with the installation 🤔 

```
❯ systemctl start  --user warp-taskbar
```

```
❯ systemctl  status --user warp-taskbar
● warp-taskbar.service - Cloudflare Zero Trust Client Taskbar
     Loaded: loaded (/run/current-system/sw/share/systemd/user/warp-taskbar.service; linked-runtime; preset: ignored)
     Active: active (running) since Tue 2025-08-19 13:12:15 CEST; 910ms ago
 Invocation: 3e02573c1eac4ca0828ac83db901a6bf
   Main PID: 563938 (warp-taskbar)
      Tasks: 30 (limit: 37800)
     Memory: 53.1M (peak: 54.1M)
        CPU: 189ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/warp-taskbar.service
             └─563938 /nix/store/jr07i0l9h9bqhphy6l4piglhqlndhgfb-cloudflare-warp-2025.5.943/bin/warp-taskbar

Aug 19 13:12:15 XXXXX-XXXX-XXXXX-XX-XXXXXXX warp-taskbar[563938]: 
```

Looks fine now, but `warp-taskbar` segfaults 💀 

```
❯ warp-taskbar
2025-08-19T11:12:30.737Z  INFO ThreadId(01) warp_taskbar::linux: App
...
(Cloudflare Zero Trust:564175): Gtk-CRITICAL **: 13:12:30.743: _gtk_style_provider_private_get_settings: assertion 'GTK_IS_STYLE_PROVIDER_PRIVATE (provider)' failed

(Cloudflare Zero Trust:564175): Gtk-CRITICAL **: 13:12:30.743: _gtk_style_provider_private_get_settings: assertion 'GTK_IS_STYLE_PROVIDER_PRIVATE (provider)' failed

(Cloudflare Zero Trust:564175): Gtk-CRITICAL **: 13:12:30.743: _gtk_style_provider_private_get_settings: assertion 'GTK_IS_STYLE_PROVIDER_PRIVATE (provider)' failed
Segmentation fault (core dumped)
```
