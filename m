From: "QF0xB" <QF0xB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {pipewire,alsa-ucm-conf}: UCM profiles don't get loaded nor detected
Date: Tue, 18 Mar 2025 12:04:03 +0000
Message-ID: <390939.c2732974811@nixpkgs.nixlore.dev>
In-Reply-To: <390939@nixpkgs.nixlore.dev>
References: <390939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390939#issuecomment-2732974811
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nonworking:
```
card 0: profiles:17 devices:12 ports:6
    properties: (11)
        use-ucm = "true"
        verbose = "true"
        alsa.card = "0"
        alsa.card_name = "HDA Intel PCH"
        alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
        alsa.driver_name = "snd_hda_intel"
        alsa.mixer_name = "Realtek ALC1220"
        alsa.components = "HDA:10ec1220,1458a0cd,00100101"
        alsa.id = "PCH"
        device.string = "0"
        device.description = "HDA Intel PCH"
    profile 0: name:"off" prio:0 (available: yes)
        description:"Off"
        devices: (0)
    profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
        description:"Analog Stereo Duplex"
        devices: (2)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 2: name:"output:analog-stereo" prio:6500 (available: no)
        description:"Analog Stereo Output"
        devices: (1)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
  * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        description:"Digital Stereo (IEC958) Output + Analog Stereo Input"
        devices: (2)
          * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 4: name:"output:iec958-stereo" prio:5500 (available: yes)
        description:"Digital Stereo (IEC958) Output"
        devices: (1)
          * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
    profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
        description:"Analog Surround 2.1 Output + Analog Stereo Input"
        devices: (2)
            device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
        description:"Analog Surround 4.1 Output + Analog Stereo Input"
        devices: (2)
            device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
        description:"Analog Surround 5.1 Output + Analog Stereo Input"
        devices: (2)
            device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 8: name:"output:analog-surround-21" prio:1300 (available: no)
        description:"Analog Surround 2.1 Output"
        devices: (1)
            device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
    profile 9: name:"output:analog-surround-41" prio:1300 (available: no)
        description:"Analog Surround 4.1 Output"
        devices: (1)
            device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
    profile 10: name:"output:analog-surround-51" prio:1300 (available: no)
        description:"Analog Surround 5.1 Output"
        devices: (1)
            device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
    profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
        description:"Analog Surround 4.0 Output + Analog Stereo Input"
        devices: (2)
            device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
        description:"Analog Surround 5.0 Output + Analog Stereo Input"
        devices: (2)
            device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 13: name:"output:analog-surround-40" prio:1200 (available: no)
        description:"Analog Surround 4.0 Output"
        devices: (1)
            device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
    profile 14: name:"output:analog-surround-50" prio:1200 (available: no)
        description:"Analog Surround 5.0 Output"
        devices: (1)
            device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
    profile 15: name:"input:analog-stereo" prio:65 (available: no)
        description:"Analog Stereo Input"
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 16: name:"pro-audio" prio:1 (available: unknown)
        description:"Pro Audio"
        devices: (4)
            device 1: direction:playback name:"pro-output-0" prio:0 flags:00000000 devices: "hw:0,0" 
            device 2: direction:playback name:"pro-output-1" prio:0 flags:00000000 devices: "hw:0,1" 
            device 3: direction:capture name:"pro-input-0" prio:0 flags:00000000 devices: "hw:0,0" 
            device 4: direction:capture name:"pro-input-2" prio:0 flags:00000000 devices: "hw:0,2" 
  * port 0: name:"analog-input-front-mic" direction:capture prio:8500 (available: no)
        properties: (4)
            port.type = "mic"
            port.availability-group = "Legacy 1"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "0"
        profiles: (8)
            profile 15: name:"input:analog-stereo" prio:65 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    port 1: name:"analog-input-rear-mic" direction:capture prio:8200 (available: no)
        properties: (4)
            port.type = "mic"
            port.availability-group = "Legacy 2"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "1"
        profiles: (8)
            profile 15: name:"input:analog-stereo" prio:65 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    port 2: name:"analog-input-linein" direction:capture prio:8100 (available: no)
        properties: (3)
            port.type = "line"
            port.availability-group = "Legacy 3"
            card.profile.port = "2"
        profiles: (8)
            profile 15: name:"input:analog-stereo" prio:65 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
        properties: (3)
            port.type = "line"
            port.availability-group = "Legacy 4"
            card.profile.port = "3"
        profiles: (12)
            profile 2: name:"output:analog-stereo" prio:6500 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 8: name:"output:analog-surround-21" prio:1300 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 13: name:"output:analog-surround-40" prio:1200 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 9: name:"output:analog-surround-41" prio:1300 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 14: name:"output:analog-surround-50" prio:1200 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 10: name:"output:analog-surround-51" prio:1300 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
        devices: (6)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
            device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
            device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
            device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
            device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
            device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
    port 4: name:"analog-output-headphones" direction:playback prio:9900 (available: no)
        properties: (4)
            port.type = "headphones"
            port.availability-group = "Legacy 5"
            device.icon_name = "audio-headphones"
            card.profile.port = "4"
        profiles: (2)
            profile 2: name:"output:analog-stereo" prio:6500 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
        devices: (1)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
  * port 5: name:"iec958-stereo-output" direction:playback prio:0 (available: unknown)
        properties: (2)
            port.type = "spdif"
            card.profile.port = "5"
        profiles: (2)
            profile 4: name:"output:iec958-stereo" prio:5500 (available: yes)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
  * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
        rate:0 channels:2
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-stereo"
            device.profile.description = "Analog Stereo"
            card.profile.device = "0"
        ports: (3)
          * port 0: name:"analog-input-front-mic" direction:capture prio:8500 (available: no)
            port 1: name:"analog-input-rear-mic" direction:capture prio:8200 (available: no)
            port 2: name:"analog-input-linein" direction:capture prio:8100 (available: no)
    device 1: direction:playback name:"pro-output-0" prio:0 flags:00000000 devices: "hw:0,0" 
        rate:48000 channels:6
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-output-0"
            device.profile.description = "Pro"
            card.profile.device = "1"
        ports: (0)
    device 2: direction:playback name:"pro-output-1" prio:0 flags:00000000 devices: "hw:0,1" 
        rate:48000 channels:2
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Digital"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Digital"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "1"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-output-1"
            device.profile.description = "Pro 1"
            card.profile.device = "2"
        ports: (0)
    device 3: direction:capture name:"pro-input-0" prio:0 flags:00000000 devices: "hw:0,0" 
        rate:48000 channels:2
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-input-0"
            device.profile.description = "Pro"
            card.profile.device = "3"
        ports: (0)
    device 4: direction:capture name:"pro-input-2" prio:0 flags:00000000 devices: "hw:0,2" 
        rate:48000 channels:2
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Alt Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Alt Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "2"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-input-2"
            device.profile.description = "Pro 2"
            card.profile.device = "4"
        ports: (0)
    device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
        rate:0 channels:2
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-stereo"
            device.profile.description = "Analog Stereo"
            card.profile.device = "5"
        ports: (2)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
            port 4: name:"analog-output-headphones" direction:playback prio:9900 (available: no)
    device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
        rate:0 channels:3
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-21"
            device.profile.description = "Analog Surround 2.1"
            card.profile.device = "6"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
        rate:0 channels:4
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-40"
            device.profile.description = "Analog Surround 4.0"
            card.profile.device = "7"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
        rate:0 channels:5
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-41"
            device.profile.description = "Analog Surround 4.1"
            card.profile.device = "8"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
        rate:0 channels:5
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-50"
            device.profile.description = "Analog Surround 5.0"
            card.profile.device = "9"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
        rate:0 channels:6
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-51"
            device.profile.description = "Analog Surround 5.1"
            card.profile.device = "10"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
  * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
        rate:0 channels:2
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Digital"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Digital"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "1"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "iec958-stereo"
            device.profile.description = "Digital Stereo (IEC958)"
            card.profile.device = "11"
        ports: (1)
          * port 5: name:"iec958-stereo-output" direction:playback prio:0 (available: unknown)
```

Working: 
```
card 0: profiles:17 devices:12 ports:6
    properties: (11)
        use-ucm = "true"
        verbose = "true"
        alsa.card = "0"
        alsa.card_name = "HDA Intel PCH"
        alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
        alsa.driver_name = "snd_hda_intel"
        alsa.mixer_name = "Realtek ALC1220"
        alsa.components = "HDA:10ec1220,1458a0cd,00100101"
        alsa.id = "PCH"
        device.string = "0"
        device.description = "HDA Intel PCH"
    profile 0: name:"off" prio:0 (available: yes)
        description:"Off"
        devices: (0)
    profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
        description:"Analog Stereo Duplex"
        devices: (2)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 2: name:"output:analog-stereo" prio:6500 (available: no)
        description:"Analog Stereo Output"
        devices: (1)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
  * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        description:"Digital Stereo (IEC958) Output + Analog Stereo Input"
        devices: (2)
          * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 4: name:"output:iec958-stereo" prio:5500 (available: yes)
        description:"Digital Stereo (IEC958) Output"
        devices: (1)
          * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
    profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
        description:"Analog Surround 2.1 Output + Analog Stereo Input"
        devices: (2)
            device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
        description:"Analog Surround 4.1 Output + Analog Stereo Input"
        devices: (2)
            device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
        description:"Analog Surround 5.1 Output + Analog Stereo Input"
        devices: (2)
            device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 8: name:"output:analog-surround-21" prio:1300 (available: no)
        description:"Analog Surround 2.1 Output"
        devices: (1)
            device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
    profile 9: name:"output:analog-surround-41" prio:1300 (available: no)
        description:"Analog Surround 4.1 Output"
        devices: (1)
            device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
    profile 10: name:"output:analog-surround-51" prio:1300 (available: no)
        description:"Analog Surround 5.1 Output"
        devices: (1)
            device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
    profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
        description:"Analog Surround 4.0 Output + Analog Stereo Input"
        devices: (2)
            device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
        description:"Analog Surround 5.0 Output + Analog Stereo Input"
        devices: (2)
            device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 13: name:"output:analog-surround-40" prio:1200 (available: no)
        description:"Analog Surround 4.0 Output"
        devices: (1)
            device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
    profile 14: name:"output:analog-surround-50" prio:1200 (available: no)
        description:"Analog Surround 5.0 Output"
        devices: (1)
            device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
    profile 15: name:"input:analog-stereo" prio:65 (available: no)
        description:"Analog Stereo Input"
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    profile 16: name:"pro-audio" prio:1 (available: unknown)
        description:"Pro Audio"
        devices: (4)
            device 1: direction:playback name:"pro-output-0" prio:0 flags:00000000 devices: "hw:0,0" 
            device 2: direction:playback name:"pro-output-1" prio:0 flags:00000000 devices: "hw:0,1" 
            device 3: direction:capture name:"pro-input-0" prio:0 flags:00000000 devices: "hw:0,0" 
            device 4: direction:capture name:"pro-input-2" prio:0 flags:00000000 devices: "hw:0,2" 
  * port 0: name:"analog-input-front-mic" direction:capture prio:8500 (available: no)
        properties: (4)
            port.type = "mic"
            port.availability-group = "Legacy 1"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "0"
        profiles: (8)
            profile 15: name:"input:analog-stereo" prio:65 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    port 1: name:"analog-input-rear-mic" direction:capture prio:8200 (available: no)
        properties: (4)
            port.type = "mic"
            port.availability-group = "Legacy 2"
            device.icon_name = "audio-input-microphone"
            card.profile.port = "1"
        profiles: (8)
            profile 15: name:"input:analog-stereo" prio:65 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    port 2: name:"analog-input-linein" direction:capture prio:8100 (available: no)
        properties: (3)
            port.type = "line"
            port.availability-group = "Legacy 3"
            card.profile.port = "2"
        profiles: (8)
            profile 15: name:"input:analog-stereo" prio:65 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
    port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
        properties: (3)
            port.type = "line"
            port.availability-group = "Legacy 4"
            card.profile.port = "3"
        profiles: (12)
            profile 2: name:"output:analog-stereo" prio:6500 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
            profile 8: name:"output:analog-surround-21" prio:1300 (available: no)
            profile 5: name:"output:analog-surround-21+input:analog-stereo" prio:1365 (available: no)
            profile 13: name:"output:analog-surround-40" prio:1200 (available: no)
            profile 11: name:"output:analog-surround-40+input:analog-stereo" prio:1265 (available: no)
            profile 9: name:"output:analog-surround-41" prio:1300 (available: no)
            profile 6: name:"output:analog-surround-41+input:analog-stereo" prio:1365 (available: no)
            profile 14: name:"output:analog-surround-50" prio:1200 (available: no)
            profile 12: name:"output:analog-surround-50+input:analog-stereo" prio:1265 (available: no)
            profile 10: name:"output:analog-surround-51" prio:1300 (available: no)
            profile 7: name:"output:analog-surround-51+input:analog-stereo" prio:1365 (available: no)
        devices: (6)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
            device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
            device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
            device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
            device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
            device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
    port 4: name:"analog-output-headphones" direction:playback prio:9900 (available: no)
        properties: (4)
            port.type = "headphones"
            port.availability-group = "Legacy 5"
            device.icon_name = "audio-headphones"
            card.profile.port = "4"
        profiles: (2)
            profile 2: name:"output:analog-stereo" prio:6500 (available: no)
            profile 1: name:"output:analog-stereo+input:analog-stereo" prio:6565 (available: no)
        devices: (1)
            device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
  * port 5: name:"iec958-stereo-output" direction:playback prio:0 (available: unknown)
        properties: (2)
            port.type = "spdif"
            card.profile.port = "5"
        profiles: (2)
            profile 4: name:"output:iec958-stereo" prio:5500 (available: yes)
          * profile 3: name:"output:iec958-stereo+input:analog-stereo" prio:5565 (available: yes)
        devices: (1)
          * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
  * device 0: direction:capture name:"analog-stereo" prio:65 flags:00000007 devices: "front:%f" 
        rate:0 channels:2
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-stereo"
            device.profile.description = "Analog Stereo"
            card.profile.device = "0"
        ports: (3)
          * port 0: name:"analog-input-front-mic" direction:capture prio:8500 (available: no)
            port 1: name:"analog-input-rear-mic" direction:capture prio:8200 (available: no)
            port 2: name:"analog-input-linein" direction:capture prio:8100 (available: no)
    device 1: direction:playback name:"pro-output-0" prio:0 flags:00000000 devices: "hw:0,0" 
        rate:48000 channels:6
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-output-0"
            device.profile.description = "Pro"
            card.profile.device = "1"
        ports: (0)
    device 2: direction:playback name:"pro-output-1" prio:0 flags:00000000 devices: "hw:0,1" 
        rate:48000 channels:2
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Digital"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Digital"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "1"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-output-1"
            device.profile.description = "Pro 1"
            card.profile.device = "2"
        ports: (0)
    device 3: direction:capture name:"pro-input-0" prio:0 flags:00000000 devices: "hw:0,0" 
        rate:48000 channels:2
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-input-0"
            device.profile.description = "Pro"
            card.profile.device = "3"
        ports: (0)
    device 4: direction:capture name:"pro-input-2" prio:0 flags:00000000 devices: "hw:0,2" 
        rate:48000 channels:2
        properties: (22)
            alsa.resolution_bits = "32"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Alt Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Alt Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "2"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            clock.name = "api.alsa.0"
            device.profile.pro = "true"
            device.profile.name = "pro-input-2"
            device.profile.description = "Pro 2"
            card.profile.device = "4"
        ports: (0)
    device 5: direction:playback name:"analog-stereo" prio:65 flags:00000000 devices: "front:%f" 
        rate:0 channels:2
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-stereo"
            device.profile.description = "Analog Stereo"
            card.profile.device = "5"
        ports: (2)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
            port 4: name:"analog-output-headphones" direction:playback prio:9900 (available: no)
    device 6: direction:playback name:"analog-surround-21" prio:13 flags:00000000 devices: "surround21:%f" 
        rate:0 channels:3
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-21"
            device.profile.description = "Analog Surround 2.1"
            card.profile.device = "6"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 7: direction:playback name:"analog-surround-40" prio:12 flags:00000000 devices: "surround40:%f" 
        rate:0 channels:4
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-40"
            device.profile.description = "Analog Surround 4.0"
            card.profile.device = "7"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 8: direction:playback name:"analog-surround-41" prio:13 flags:00000000 devices: "surround41:%f" 
        rate:0 channels:5
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-41"
            device.profile.description = "Analog Surround 4.1"
            card.profile.device = "8"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 9: direction:playback name:"analog-surround-50" prio:12 flags:00000000 devices: "surround50:%f" 
        rate:0 channels:5
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-50"
            device.profile.description = "Analog Surround 5.0"
            card.profile.device = "9"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
    device 10: direction:playback name:"analog-surround-51" prio:13 flags:00000000 devices: "surround51:%f" 
        rate:0 channels:6
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Analog"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Analog"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "0"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "analog-surround-51"
            device.profile.description = "Analog Surround 5.1"
            card.profile.device = "10"
        ports: (1)
            port 3: name:"analog-output-lineout" direction:playback prio:9000 (available: no)
  * device 11: direction:playback name:"iec958-stereo" prio:55 flags:00000015 devices: "iec958:%f" 
        rate:0 channels:2
        properties: (20)
            alsa.resolution_bits = "16"
            alsa.card = "0"
            alsa.card_name = "HDA Intel PCH"
            alsa.long_card_name = "HDA Intel PCH at 0x55630000 irq 169"
            alsa.driver_name = "snd_hda_intel"
            alsa.mixer_name = "Realtek ALC1220"
            alsa.components = "HDA:10ec1220,1458a0cd,00100101"
            alsa.id = "ALC1220 Digital"
            device.api = "alsa"
            device.class = "sound"
            alsa.class = "generic"
            alsa.subclass = "generic-mix"
            alsa.name = "ALC1220 Digital"
            alsa.subdevice = "0"
            alsa.subdevice_name = "subdevice #0"
            alsa.device = "1"
            alsa.sync.id = "00000000:00000000:00000000:00000000"
            device.profile.name = "iec958-stereo"
            device.profile.description = "Digital Stereo (IEC958)"
            card.profile.device = "11"
        ports: (1)
          * port 5: name:"iec958-stereo-output" direction:playback prio:0 (available: unknown)
```


I don't see anything correlating to the device here. But I can confirm it is working. (in the second example)
