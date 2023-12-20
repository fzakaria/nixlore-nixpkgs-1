From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After update to 23.11 audio input exhibits weird behaviour
Date: Wed, 20 Dec 2023 22:03:02 +0000
Message-ID: <275431.c1865201530@nixpkgs.nixlore.dev>
In-Reply-To: <275431@nixpkgs.nixlore.dev>
References: <275431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275431#issuecomment-1865201530
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information that might be useful for troubleshooting:
```sh
<user>@nixos /e/nixos> wpctl status
PipeWire 'pipewire-0' [0.3.71, user@nixos, cookie:905479023]
 └─ Clients:
        31. WirePlumber                         [0.3.85, user@nixos, pid:1275]
        32. WirePlumber [export]                [0.3.85, user@nixos, pid:1275]
        39. .gnome-shell-wrapped                [0.3.85, user@nixos, pid:1402]
        40. pipewire                            [0.3.85, user@nixos, pid:1920]
        42. GNOME Shell Volume Control          [0.3.85, user@nixos, pid:1402]
        59. GNOME Volume Control Media Keys     [0.3.85, user@nixos, pid:1547]
        60. .xdg-desktop-portal-wrapped         [0.3.85, user@nixos, pid:1968]
        61. WEBRTC VoiceEngine                  [0.3.85, user@nixos, pid:2984]
        62. WEBRTC VoiceEngine                  [0.3.85, user@nixos, pid:2984]
        63. Chromium input                      [0.3.85, user@nixos, pid:3674]
        64. Steam Voice Settings                [0.3.85, user@nixos, pid:3064]
        65. Steam                               [0.3.85, user@nixos, pid:3064]
        72. Firefox                             [0.3.85, user@nixos, pid:5852]
        78. Chromium input                      [0.3.85, user@nixos, pid:4434]
        79. wpctl                               [0.3.85, user@nixos, pid:28454]

Audio
 ├─ Devices:
 │      43. Navi 31 HDMI/DP Audio               [alsa]
 │      44. USB MICROPHONE                      [alsa]
 │      45. FiiO K7                             [alsa]
 │      46. Built-in Audio                      [alsa]
 │  
 ├─ Sinks:
 │  *   50. FiiO K7 Digital Stereo (IEC958)     [vol: 1.00]
 │      51. Navi 31 HDMI/DP Audio Digital Stereo (HDMI) [vol: 1.00 MUTED]
 │  
 ├─ Sink endpoints:
 │  
 ├─ Sources:
 │  *   41. USB MICROPHONE  Digital Stereo (IEC958) [vol: 1.00]
 │  
 ├─ Source endpoints:
 │  
 └─ Streams:
        80. WEBRTC VoiceEngine                                          
             76. input_FL        < USB MICROPHONE:capture_FL	[active]
             81. monitor_FL     
             83. input_FR        < USB MICROPHONE:capture_FR	[active]
             88. monitor_FR     
        91. Firefox                                                     
             73. output_FL       > FiiO K7:playback_FL	[active]
             85. output_FR       > FiiO K7:playback_FR	[active]

Video
 ├─ Devices:
 │  
 ├─ Sinks:
 │  
 ├─ Sink endpoints:
 │  
 ├─ Sources:
 │  
 ├─ Source endpoints:
 │  
 └─ Streams:

Settings
 └─ Default Configured Node Names:
         0. Audio/Sink    alsa_output.usb-GuangZhou_FiiO_Electronics_Co._Ltd_FiiO_K7-00.iec958-stereo
         1. Audio/Source  alsa_input.usb-USB_MICROPHONE_USB_MICROPHONE_20190809-00.iec958-stereo
<user>@nixos /e/nixos> wpctl inspect 41
id 41, type PipeWire:Interface:Node
    alsa.card = "2"
    alsa.card_name = "USB MICROPHONE"
    alsa.class = "generic"
    alsa.device = "0"
    alsa.driver_name = "snd_usb_audio"
    alsa.id = "USB Audio"
    alsa.long_card_name = "USB MICROPHONE USB MICROPHONE at usb-0000:00:14.0-4, full speed"
    alsa.name = "USB Audio"
    alsa.resolution_bits = "16"
    alsa.subclass = "generic-mix"
    alsa.subdevice = "0"
    alsa.subdevice_name = "subdevice #0"
    api.alsa.card.longname = "USB MICROPHONE USB MICROPHONE at usb-0000:00:14.0-4, full speed"
    api.alsa.card.name = "USB MICROPHONE"
    api.alsa.headroom = "512"
    api.alsa.path = "iec958:2"
    api.alsa.pcm.card = "2"
    api.alsa.pcm.stream = "capture"
    api.alsa.period-num = "64"
    api.alsa.period-size = "512"
    audio.adapt.follower = ""
    audio.channels = "2"
    audio.position = "FL,FR"
    card.profile.device = "3"
  * client.id = "32"
    clock.quantum-limit = "8192"
    device.api = "alsa"
    device.class = "sound"
  * device.id = "44"
    device.profile.description = "Digital Stereo (IEC958)"
    device.profile.name = "iec958-stereo"
    device.routes = "1"
  * factory.id = "18"
    factory.mode = "split"
    factory.name = "api.alsa.pcm.source"
    library.name = "audioconvert/libspa-audioconvert"
  * media.class = "Audio/Source"
  * node.description = "USB MICROPHONE  Digital Stereo (IEC958)"
    node.driver = "true"
    node.max-latency = "16384/48000"
  * node.name = "alsa_input.usb-USB_MICROPHONE_USB_MICROPHONE_20190809-00.iec958-stereo"
  * node.nick = "USB MICROPHONE"
    node.pause-on-idle = "false"
  * object.path = "alsa:pcm:2:iec958:2:capture"
  * object.serial = "199"
  * priority.driver = "2008"
  * priority.session = "2008"
```
Still haven't been able to figure this out myself. Audio on linux is hella confusing to me :sweat_smile:
