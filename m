From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk's headless mode.
Date: Sat, 24 May 2025 14:15:56 +0000
Message-ID: <323554.c2906854889@nixpkgs.nixlore.dev>
In-Reply-To: <323554@nixpkgs.nixlore.dev>
References: <323554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323554#issuecomment-2906854889
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, rustdesk-flutter should get patched/upstreamed to apply these permissions to itself like KDE Remote Desktop does, that will stop the KDE Plasma Sharing popup for self-launches.

When kwin launches "rustdesk" (after running the Python script), i.e. self-launch, there's no popup, but if Konsole runs "rustdesk" the popup comes back because parent pid isn't kwin.

The second problem is Wayland isn't supported in rustdesk... it works until screen resolution or connected monitors change if client is attached ... rendering dies (sound and input still work) and reconnects get fail to get "Capturer" with rustdesk log indicating connection reset.  Rustdesk gui dies but rustdesk process stays alive on the socket and must be pkilled and restarted so the rustdesk client can connect again... here is a script that does that but needs parent process to have python permissions for it to stop the popup.  (Maybe is should be part of a systemd unit or something, but I'm just messing around with it for now.)

loop_rustdesk.sh
~~~sh
#!/usr/bin/env bash

# MARK: Terminal colour codes
export COLOR_NC='\e[0m' # No Color
export COLOR_BLACK='\e[0;30m'
export COLOR_GRAY='\e[1;30m'
export COLOR_RED='\e[0;31m'
export COLOR_LIGHT_RED='\e[1;31m'
export COLOR_GREEN='\e[0;32m'
export COLOR_LIGHT_GREEN='\e[1;32m'
export COLOR_BROWN='\e[0;33m'
export COLOR_YELLOW='\e[1;33m'
export COLOR_BLUE='\e[0;34m'
export COLOR_LIGHT_BLUE='\e[1;34m'
export COLOR_PURPLE='\e[0;35m'
export COLOR_LIGHT_PURPLE='\e[1;35m'
export COLOR_CYAN='\e[0;36m'
export COLOR_LIGHT_CYAN='\e[1;36m'
export COLOR_LIGHT_GRAY='\e[0;37m'
export COLOR_WHITE='\e[1;37m'

echoc() {
    local color=$1
    shift
    local message="$@"
    echo -e "${color}${message}${COLOR_NC}"
}

# MARK: RustDesk
alias unlock_seat0='loginctl unlock-session $(loginctl list-sessions | grep seat0 | cut -b1-8)'
function loop_rustdesk() {
  # Ensure we are running in a GUI session
  [ -z "$DISPLAY" ] && echo "Error: DISPLAY is not set. This script must be run in a graphical (local) session." && return 1

  # Kill RustDesk processes (use pgrep instead of killall)
  pgrep rustdesk && echoc $COLOR_YELLOW "$(date +'%x%X') - Stopping already running RustDesk, will restart momentarily..." && pkill -9 rustdesk

  echoc $COLOR_GREEN "$(date +'%x%X') - Starting RustDesk loop..."

  # Path to RustDesk logs (adjust if needed)
  LOG_FILE="$HOME/.local/share/logs/RustDesk/rustdesk_rCURRENT.log"

  while true; do
    echoc $COLOR_LIGHT_GREEN "$(date +'%x%X') - Starting RustDesk..."
    rustdesk &

    # Give RustDesk time to initialize and write logs
    sleep 5

    # Watch log for specific capturer error (modify error string as needed)
    if tail -n 0 -F "$LOG_FILE" | grep -q -m 1 -E "Connection closed: Reset by the peer|cannot create"; then
      echoc $COLOR_LIGHT_RED "$(date +'%x%X') - Detected capturer failure. Killing RustDesk..."

      # Kill RustDesk processes (use pgrep instead of killall)
      pkill -9 rustdesk

      # Wait briefly before restarting
      sleep 2
    fi
  done
}

loop_rustdesk
~~~
