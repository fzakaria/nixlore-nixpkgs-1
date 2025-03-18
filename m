From: "QF0xB" <QF0xB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {pipewire,alsa-ucm-conf}: UCM profiles don't get loaded nor detected
Date: Tue, 18 Mar 2025 12:11:07 +0000
Message-ID: <390939.c2732995638@nixpkgs.nixlore.dev>
In-Reply-To: <390939@nixpkgs.nixlore.dev>
References: <390939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390939#issuecomment-2732995638
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok!

Non-Working:
```
E            acp.c:425   error pcm info: No such device
E            acp.c:375   error iterating devices: No such device
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such device
E       alsa-ucm.c:1232  Failed to find a working mixer device (_ucm0001.hw:GoXLRMini).
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
E      alsa-util.c:1875  Error opening hctl device: No such file or directory
card 2: profiles:3 devices:9 ports:8
    properties: (11)
        use-ucm = "true"
        verbose = "true"
        alsa.card = "2"
        alsa.card_name = "GoXLRMini"
        alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
        alsa.driver_name = "snd_usb_audio"
        alsa.mixer_name = "USB Mixer"
        alsa.components = "USB1220:8fe4"
        alsa.id = "GoXLRMini"
        device.string = "2"
        device.description = "GoXLRMini"
    profile 0: name:"off" prio:0 (available: yes)
        description:"Off"
        devices: (0)
    profile 1: name:"HiFi" prio:10100 (available: unknown)
        description:"Default Alsa Profile"
        devices: (8)
            device 1: direction:playback name:"HiFi: Line3: sink" prio:500 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,8,9" 
            device 2: direction:playback name:"HiFi: Headphones: sink" prio:200 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,4,5" 
            device 3: direction:playback name:"HiFi: Line2: sink" prio:400 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,6,7" 
            device 4: direction:playback name:"HiFi: Line1: sink" prio:300 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,2,3" 
            device 5: direction:playback name:"HiFi: Speaker: sink" prio:100 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,0,1" 
            device 6: direction:capture name:"HiFi: Line5: source" prio:300 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,4,5" 
            device 7: direction:capture name:"HiFi: Headset: source" prio:100 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,2,3" 
            device 8: direction:capture name:"HiFi: Line4: source" prio:200 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,0,1" 
  * profile 2: name:"pro-audio" prio:1 (available: yes)
        description:"Pro Audio"
        devices: (1)
          * device 0: direction:playback name:"pro-output-0" prio:0 flags:00000001 devices: "hw:2,0" 
    port 0: name:"[Out] Line3" direction:playback prio:500 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-speakers"
            card.profile.port = "0"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 1: direction:playback name:"HiFi: Line3: sink" prio:500 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,8,9" 
    port 1: name:"[Out] Headphones" direction:playback prio:200 (available: unknown)
        properties: (3)
            port.type = "headphones"
            device.icon_name = "audio-headphones"
            card.profile.port = "1"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 2: direction:playback name:"HiFi: Headphones: sink" prio:200 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,4,5" 
    port 2: name:"[Out] Line2" direction:playback prio:400 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-speakers"
            card.profile.port = "2"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 3: direction:playback name:"HiFi: Line2: sink" prio:400 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,6,7" 
    port 3: name:"[Out] Line1" direction:playback prio:300 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-speakers"
            card.profile.port = "3"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 4: direction:playback name:"HiFi: Line1: sink" prio:300 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,2,3" 
    port 4: name:"[Out] Speaker" direction:playback prio:100 (available: unknown)
        properties: (3)
            port.type = "speaker"
            device.icon_name = "audio-speakers"
            card.profile.port = "4"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 5: direction:playback name:"HiFi: Speaker: sink" prio:100 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,0,1" 
    port 5: name:"[In] Line5" direction:capture prio:300 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "5"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 6: direction:capture name:"HiFi: Line5: source" prio:300 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,4,5" 
    port 6: name:"[In] Headset" direction:capture prio:100 (available: unknown)
        properties: (3)
            port.type = "headset"
            device.icon_name = "audio-headset"
            card.profile.port = "6"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 7: direction:capture name:"HiFi: Headset: source" prio:100 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,2,3" 
    port 7: name:"[In] Line4" direction:capture prio:200 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "7"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 8: direction:capture name:"HiFi: Line4: source" prio:200 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,0,1" 
  * device 0: direction:playback name:"pro-output-0" prio:0 flags:00000001 devices: "hw:2,0" 
        rate:48000 channels:0
        properties: (3)
            device.profile.name = "pro-output-0"
            device.profile.description = "Pro"
            card.profile.device = "0"
        ports: (0)
    device 1: direction:playback name:"HiFi: Line3: sink" prio:500 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,8,9" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line3: sink"
            device.profile.description = "Sample"
            card.profile.device = "1"
        ports: (1)
            port 0: name:"[Out] Line3" direction:playback prio:500 (available: unknown)
    device 2: direction:playback name:"HiFi: Headphones: sink" prio:200 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,4,5" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-headphones"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Headphones: sink"
            device.profile.description = "Chat"
            card.profile.device = "2"
        ports: (1)
            port 1: name:"[Out] Headphones" direction:playback prio:200 (available: unknown)
    device 3: direction:playback name:"HiFi: Line2: sink" prio:400 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,6,7" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line2: sink"
            device.profile.description = "Music"
            card.profile.device = "3"
        ports: (1)
            port 2: name:"[Out] Line2" direction:playback prio:400 (available: unknown)
    device 4: direction:playback name:"HiFi: Line1: sink" prio:300 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,2,3" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line1: sink"
            device.profile.description = "Game"
            card.profile.device = "4"
        ports: (1)
            port 3: name:"[Out] Line1" direction:playback prio:300 (available: unknown)
    device 5: direction:playback name:"HiFi: Speaker: sink" prio:100 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,0,1" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Speaker: sink"
            device.profile.description = "System"
            card.profile.device = "5"
        ports: (1)
            port 4: name:"[Out] Speaker" direction:playback prio:100 (available: unknown)
    device 6: direction:capture name:"HiFi: Line5: source" prio:300 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,4,5" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-input-microphone"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line5: source"
            device.profile.description = "Sampler"
            card.profile.device = "6"
        ports: (1)
            port 5: name:"[In] Line5" direction:capture prio:300 (available: unknown)
    device 7: direction:capture name:"HiFi: Headset: source" prio:100 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,2,3" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-headset"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Headset: source"
            device.profile.description = "Chat Mic"
            card.profile.device = "7"
        ports: (1)
            port 6: name:"[In] Headset" direction:capture prio:100 (available: unknown)
    device 8: direction:capture name:"HiFi: Line4: source" prio:200 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,0,1" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-input-microphone"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line4: source"
            device.profile.description = "Broadcast Stream Mix"
            card.profile.device = "8"
        ports: (1)
            port 7: name:"[In] Line4" direction:capture prio:200 (available: unknown)
```

Working:
```
card 2: profiles:3 devices:10 ports:8
    properties: (11)
        use-ucm = "true"
        verbose = "true"
        alsa.card = "2"
        alsa.card_name = "GoXLRMini"
        alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
        alsa.driver_name = "snd_usb_audio"
        alsa.mixer_name = "USB Mixer"
        alsa.components = "USB1220:8fe4"
        alsa.id = "GoXLRMini"
        device.string = "2"
        device.description = "GoXLRMini"
    profile 0: name:"off" prio:0 (available: yes)
        description:"Off"
        devices: (0)
    profile 1: name:"HiFi" prio:10100 (available: unknown)
        description:"Default Alsa Profile"
        devices: (8)
            device 2: direction:playback name:"HiFi: Line3: sink" prio:500 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,8,9" 
            device 3: direction:playback name:"HiFi: Headphones: sink" prio:200 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,4,5" 
            device 4: direction:playback name:"HiFi: Line2: sink" prio:400 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,6,7" 
            device 5: direction:playback name:"HiFi: Line1: sink" prio:300 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,2,3" 
            device 6: direction:playback name:"HiFi: Speaker: sink" prio:100 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,0,1" 
            device 7: direction:capture name:"HiFi: Line5: source" prio:300 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,4,5" 
            device 8: direction:capture name:"HiFi: Headset: source" prio:100 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,2,3" 
            device 9: direction:capture name:"HiFi: Line4: source" prio:200 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,0,1" 
  * profile 2: name:"pro-audio" prio:1 (available: yes)
        description:"Pro Audio"
        devices: (2)
          * device 0: direction:playback name:"pro-output-0" prio:0 flags:00000001 devices: "hw:2,0" 
          * device 1: direction:capture name:"pro-input-0" prio:0 flags:00000001 devices: "hw:2,0" 
    port 0: name:"[Out] Line3" direction:playback prio:500 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-speakers"
            card.profile.port = "0"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 2: direction:playback name:"HiFi: Line3: sink" prio:500 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,8,9" 
    port 1: name:"[Out] Headphones" direction:playback prio:200 (available: unknown)
        properties: (3)
            port.type = "headphones"
            device.icon_name = "audio-headphones"
            card.profile.port = "1"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 3: direction:playback name:"HiFi: Headphones: sink" prio:200 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,4,5" 
    port 2: name:"[Out] Line2" direction:playback prio:400 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-speakers"
            card.profile.port = "2"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 4: direction:playback name:"HiFi: Line2: sink" prio:400 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,6,7" 
    port 3: name:"[Out] Line1" direction:playback prio:300 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-speakers"
            card.profile.port = "3"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 5: direction:playback name:"HiFi: Line1: sink" prio:300 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,2,3" 
    port 4: name:"[Out] Speaker" direction:playback prio:100 (available: unknown)
        properties: (3)
            port.type = "speaker"
            device.icon_name = "audio-speakers"
            card.profile.port = "4"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 6: direction:playback name:"HiFi: Speaker: sink" prio:100 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,0,1" 
    port 5: name:"[In] Line5" direction:capture prio:300 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "5"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 7: direction:capture name:"HiFi: Line5: source" prio:300 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,4,5" 
    port 6: name:"[In] Headset" direction:capture prio:100 (available: unknown)
        properties: (3)
            port.type = "headset"
            device.icon_name = "audio-headset"
            card.profile.port = "6"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 8: direction:capture name:"HiFi: Headset: source" prio:100 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,2,3" 
    port 7: name:"[In] Line4" direction:capture prio:200 (available: unknown)
        properties: (3)
            port.type = "line"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "7"
        profiles: (1)
            profile 1: name:"HiFi" prio:10100 (available: unknown)
        devices: (1)
            device 9: direction:capture name:"HiFi: Line4: source" prio:200 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,0,1" 
  * device 0: direction:playback name:"pro-output-0" prio:0 flags:00000001 devices: "hw:2,0" 
        rate:48000 channels:10
        properties: (26)
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.2"
            device.profile.pro = "true"
            node.group = "pro-audio-2"
            node.link-group = "pro-audio-2"
            api.alsa.auto-link = "true"
            api.alsa.disable-tsched = "true"
            device.profile.name = "pro-output-0"
            device.profile.description = "Pro"
            card.profile.device = "0"
        ports: (0)
  * device 1: direction:capture name:"pro-input-0" prio:0 flags:00000001 devices: "hw:2,0" 
        rate:48000 channels:21
        properties: (26)
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.2"
            device.profile.pro = "true"
            node.group = "pro-audio-2"
            node.link-group = "pro-audio-2"
            api.alsa.auto-link = "true"
            api.alsa.disable-tsched = "true"
            device.profile.name = "pro-input-0"
            device.profile.description = "Pro"
            card.profile.device = "1"
        ports: (0)
    device 2: direction:playback name:"HiFi: Line3: sink" prio:500 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,8,9" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line3: sink"
            device.profile.description = "Sample"
            card.profile.device = "2"
        ports: (1)
            port 0: name:"[Out] Line3" direction:playback prio:500 (available: unknown)
    device 3: direction:playback name:"HiFi: Headphones: sink" prio:200 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,4,5" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-headphones"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Headphones: sink"
            device.profile.description = "Chat"
            card.profile.device = "3"
        ports: (1)
            port 1: name:"[Out] Headphones" direction:playback prio:200 (available: unknown)
    device 4: direction:playback name:"HiFi: Line2: sink" prio:400 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,6,7" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line2: sink"
            device.profile.description = "Music"
            card.profile.device = "4"
        ports: (1)
            port 2: name:"[Out] Line2" direction:playback prio:400 (available: unknown)
    device 5: direction:playback name:"HiFi: Line1: sink" prio:300 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,2,3" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line1: sink"
            device.profile.description = "Game"
            card.profile.device = "5"
        ports: (1)
            port 3: name:"[Out] Line1" direction:playback prio:300 (available: unknown)
    device 6: direction:playback name:"HiFi: Speaker: sink" prio:100 flags:00000008 devices: "goxlr_stereo_out:GoXLRMini,0,0,1" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-speakers"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Speaker: sink"
            device.profile.description = "System"
            card.profile.device = "6"
        ports: (1)
            port 4: name:"[Out] Speaker" direction:playback prio:100 (available: unknown)
    device 7: direction:capture name:"HiFi: Line5: source" prio:300 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,4,5" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-input-microphone"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line5: source"
            device.profile.description = "Sampler"
            card.profile.device = "7"
        ports: (1)
            port 5: name:"[In] Line5" direction:capture prio:300 (available: unknown)
    device 8: direction:capture name:"HiFi: Headset: source" prio:100 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,2,3" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-headset"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Headset: source"
            device.profile.description = "Chat Mic"
            card.profile.device = "8"
        ports: (1)
            port 6: name:"[In] Headset" direction:capture prio:100 (available: unknown)
    device 9: direction:capture name:"HiFi: Line4: source" prio:200 flags:00000008 devices: "goxlr_stereo_in:GoXLRMini,0,0,1" 
        rate:0 channels:2
        properties: (22)
            device.icon_name = "audio-input-microphone"
            alsa.mixer_device = "_ucm0001.hw:GoXLRMini"
            alsa.resolution_bits = "32"
            alsa.card = "2"
            alsa.card_name = "GoXLRMini"
            alsa.long_card_name = "TC-Helicon GoXLRMini at usb-0000:00:14.0-8, high speed"
            alsa.driver_name = "snd_usb_audio"
            alsa.mixer_name = "USB Mixer"
            alsa.components = "USB1220:8fe4"
            alsa.id = "USB Audio"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "USB Audio"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "HiFi: Line4: source"
            device.profile.description = "Broadcast Stream Mix"
            card.profile.device = "9"
        ports: (1)
            port 7: name:"[In] Line4" direction:capture prio:200 (available: unknown)
```
