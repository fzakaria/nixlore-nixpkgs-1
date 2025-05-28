From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crashes when maximizing
Date: Wed, 28 May 2025 23:54:32 +0000
Message-ID: <411554.c2917865209@nixpkgs.nixlore.dev>
In-Reply-To: <411554@nixpkgs.nixlore.dev>
References: <411554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411554#issuecomment-2917865209
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide the stack trace?

Here is the stack trace, by required steps, for two distinct crashes.

  pid 5056
```bash
# pid 5056
(gdb) bt
#0  0x00007f41d199a1c9 in ?? ()
#1  0x0000000000001e00 in ?? ()
#2  0x0000000000000040 in ?? ()
#3  0xfff90000fff90000 in ?? ()
#4  0x0000000000000040 in ?? ()
#5  0x00007f41c7ffe720 in ?? ()
#6  0x00007f419c000000 in ?? ()
#7  0x0000000000000001 in ?? ()
#8  0x0000000000000400 in ?? ()
#9  0x00000000007ad000 in ?? ()
#10 0x00007f41d199a4b5 in ?? ()
#11 0x0000000000000040 in ?? ()
#12 0x00007f41c7ffe720 in ?? ()
#13 0x00000036c7ffe730 in ?? ()
#14 0x0000008000001e00 in ?? ()
#15 0x0000000000000000 in ?? ()
(gdb) 
```
  pid 4869
```bash
# pid 4869
(gdb) bt
#0  0x00007fa96f59a1c9 in ?? ()
#1  0x0000000000001e00 in ?? ()
#2  0x0000000000000040 in ?? ()
#3  0x0000000000000090 in ?? ()
#4  0x0000000000000040 in ?? ()
#5  0x00007fa953ffe720 in ?? ()
#6  0x00007fa92e7fd000 in ?? ()
#7  0x0000000000000001 in ?? ()
#8  0x0000000000000400 in ?? ()
#9  0x00000000007ad000 in ?? ()
#10 0x00007fa96f59a4b5 in ?? ()
#11 0x0000000000000040 in ?? ()
#12 0x00007fa953ffe720 in ?? ()
#13 0x00000036fe4f8001 in ?? ()
#14 0x0000000000001e00 in ?? ()
#15 0x0000000000068000 in ?? ()
#16 0x00007fa9ec035e20 in ?? ()
#17 0x000000001e6f97d8 in ?? ()
#18 0x0000000000000001 in ?? ()
#19 0x0000000000000036 in ?? ()
#20 0x00007fa953ffe720 in ?? ()
#21 0x0000000000000001 in ?? ()
#22 0x00007fa96f6e7a78 in ?? ()
#23 0x0000000000000000 in ?? ()
(gdb) 
```
---

The configuration required to run the stack trace made it harder to replicate the crash.

This script reproduces the crash even in this erratic/anomalous scenario:

  To reproduce
```bash
#!/usr/bin/env bash

if ! command -v xdotool &> /dev/null; then
  echo "Need 'pkgs.xdotool' installed. Exiting..."
  echo "Do 'nix-shell -p xdotool' and run again."
  exit 1
fi

if [ -z "$XTERM_VERSION" ]; then
  echo "ERROR: Execute this script on XTerm. Exiting..."
  exit 1
fi

# Open KGX in new window
kgx --gapplication-app-id "crash.test" &
KGXPID="$!"

sleep 2

# Find KGX window
WINDOW_ID=$(xdotool search --pid "$KGXPID" | sort | tail -n 1)

if [ -z "$WINDOW_ID" ]; then
  echo "KGX window not found. Check if class name is correct or if application opened."
  exit 1
fi

# Activate KGX window
xdotool windowactivate "$WINDOW_ID"

xdotool type "# Make crash in 2 seconds..."
sleep 0.5
xdotool key "Return"
sleep 2

count=0
while [ $count -lt 100 ]; do
  echo "Loop number: $count"

  # Maximize
  xdotool key "super+Up"
  sleep 0.5

  # Restore
  xdotool key "super+Down"
  sleep 0.5

  # Add counter
  count=$((count + 1))

  # Verify window still exists
  xdotool getwindowgeometry "$WINDOW_ID" > /dev/null 2>&1
  if [ $? -ne 0 ]; then
    echo "Waiting to end... "
    sleep 1
    exit 1
  fi
done

echo "Script Done."
```
---

## Adicional Context

Researching the topic it seems that gnome 48 introduces a big change to the artifact builder.
So here's some additional context, just in case.

This is executed in an `xrdp` of advanced session on a hyperV VM.
- VM version: 12
- X11 session
- xrdp server version: 0.10.1
- xrdp client: mstsc (WIndows builtin)

I observed the same behavior with `gnome-text-editor`. Same type of crash.
