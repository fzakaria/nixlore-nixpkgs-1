From: "RDeRenzi" <RDeRenzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snapshot cannot play camera stream
Date: Fri, 17 Jan 2025 11:14:26 +0000
Message-ID: <261217.c2598117009@nixpkgs.nixlore.dev>
In-Reply-To: <261217@nixpkgs.nixlore.dev>
References: <261217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261217#issuecomment-2598117009
X-GitHub-Login: RDeRenzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm on Ubuntu 24.04 and  I do not see my MIPI camera on snapshot although I can use it in browser applications. suggestions are welcome. Thanks!
**Error message is**
2025-01-17T11:10:34.946814Z  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)    
2025-01-17T11:10:34.946826Z  INFO snapshot::application::imp: Version: 46.2    
2025-01-17T11:10:34.946827Z  INFO snapshot::application::imp: Datadir: /usr/share/snapshot    
2025-01-17T11:10:35.448212Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2025-01-17T11:10:35.450467Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2025-01-17T11:10:35.450821Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: can't negotiate buffers on port
Some("../src/gst/gstpipewiresrc.c(692): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
2025-01-17T11:10:35.450849Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
Internal data stream error.
Some("../libs/gst/base/gstbasesrc.c(3177): gst_base_src_loop (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir:\nstreaming stopped, reason not-negotiated (-4)") 

**Snapshot debugging information is**
Library Details:

Aperture 0.6.0
GStreamer 1.24.2
Pipewire 1.0.5
Gtk 4.14.2

Cameras:

Intel MIPI Camera (V4L2) Video/Source: {
    "object.path": (gchararray) "v4l2:/dev/video0",
    "device.devids": (gchararray) "20736",
    "api.v4l2.cap.version": (gchararray) "6.8.12",
    "api.v4l2.cap.device-caps": (gchararray) "05200001",
    "factory.name": (gchararray) "api.v4l2.source",
    "api.v4l2.cap.bus_info": (gchararray) "platform:v4l2loopback-000",
    "media.class": (gchararray) "Video/Source",
    "node.name": (gchararray) "v4l2_input._sys_devices_virtual_video4linux_video0",
    "api.v4l2.path": (gchararray) "/dev/video0",
    "priority.session": (gchararray) "1000",
    "factory.id": (gchararray) "10",
    "media.role": (gchararray) "Camera",
    "device.api": (gchararray) "v4l2",
    "node.pause-on-idle": (gchararray) "false",
    "object.serial": (gchararray) "48",
    "api.v4l2.cap.card": (gchararray) "Intel MIPI Camera",
    "node.nick": (gchararray) "Intel MIPI Camera",
    "api.v4l2.cap.driver": (gchararray) "v4l2 loopback",
    "device.id": (gchararray) "47",
    "clock.quantum-limit": (gchararray) "8192",
    "object.id": (gchararray) "48",
    "api.v4l2.cap.capabilities": (gchararray) "85200001",
    "client.id": (gchararray) "33",
    "node.driver": (gchararray) "true",
    "node.description": (gchararray) "Intel MIPI Camera (V4L2)",
}
