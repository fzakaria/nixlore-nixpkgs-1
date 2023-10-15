From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snapshot cannot play camera stream
Date: Sun, 15 Oct 2023 13:36:53 +0000
Message-ID: <261217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using Snapshot from the [gnome branch](https://github.com/NixOS/nixpkgs/pull/247766) on my laptop, it does not display any camera output. I tried with ugly plugins as well:
```ShellSession
$ GST_PLUGIN_SYSTEM_PATH_1_0=/nix/store/v41i6g3fhb9wkqf006ql0y5j5dv68rly-gst-plugins-ugly-1.22.5/lib/gstreamer-1.0 RUST_LOG=snapshot=debug,aperture=debug RUST_BACKTRACE=1 GST_DEBUG=3 snapshot
  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)    
  INFO snapshot::application::imp: Version: 45.0    
  INFO snapshot::application::imp: Datadir: /nix/store/r273hlp4pyq2s7a3iwpg7lc7pgsx8637-snapshot-45.0/share/snapshot    
 DEBUG snapshot::application::imp: Application::startup    
 DEBUG snapshot::application::imp: Application::activate    
 DEBUG aperture::viewfinder::imp: Setup recording    
 DEBUG snapshot::widgets::gallery: Done loading 0 pictures    
 DEBUG snapshot::widgets::gallery: Done loading 0 videos    
 DEBUG aperture::device_provider: Starting device provider with file descriptor: 24    
 DEBUG snapshot::widgets::camera: Device provider started    
 DEBUG aperture::device_provider: Camera added: Dummy video device (0x0000) (V4L2), target-object: Some(51)
Properties {
    "api.v4l2.cap.bus_info": (gchararray) "platform:v4l2loopback-000",
    "api.v4l2.cap.capabilities": (gchararray) "85200003",
    "api.v4l2.cap.card": (gchararray) "Dummy video device (0x0000)",
    "api.v4l2.cap.device-caps": (gchararray) "05200003",
    "api.v4l2.cap.driver": (gchararray) "v4l2 loopback",
    "api.v4l2.cap.version": (gchararray) "6.5.7",
    "api.v4l2.path": (gchararray) "/dev/video0",
    "client.id": (gchararray) "33",
    "clock.quantum-limit": (gchararray) "8192",
    "device.api": (gchararray) "v4l2",
    "device.devids": (gchararray) "20736",
    "device.id": (gchararray) "44",
    "factory.id": (gchararray) "10",
    "factory.name": (gchararray) "api.v4l2.source",
    "media.class": (gchararray) "Video/Source",
    "media.role": (gchararray) "Camera",
    "node.description": (gchararray) "Dummy video device (0x0000) (V4L2)",
    "node.driver": (gchararray) "true",
    "node.name": (gchararray) "v4l2_input._sys_devices_virtual_video4linux_video0",
    "node.nick": (gchararray) "Dummy video device (0x0000)",
    "node.pause-on-idle": (gchararray) "false",
    "object.id": (gchararray) "51",
    "object.path": (gchararray) "v4l2:/dev/video0",
    "object.serial": (gchararray) "51",
    "priority.session": (gchararray) "1000",
}    
0:00:00.534912023 59201 0x7f7ea0003010 FIXME                default gstutils.c:4036:gst_pad_create_stream_id_internal:<preview-appsrc:src> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.535238065 59201 0x7f7ea00032b0 FIXME                default gstutils.c:4036:gst_pad_create_stream_id_internal:<camerasrc-real-src-actual-src-pipewir:src> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.653451152 59201 0x7f7e40003710 WARN             pipewiresrc gstpipewiresrc.c:685:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: no more input formats
0:00:00.653532015 59201 0x7f7e40003710 WARN             pipewiresrc gstpipewiresrc.c:685:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: no more input formats
0:00:00.653871366 59201 0x7f7ea00032b0 WARN                 basesrc gstbasesrc.c:3132:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: Internal data stream error.
0:00:00.653915174 59201 0x7f7ea00032b0 WARN                 basesrc gstbasesrc.c:3132:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: streaming stopped, reason not-negotiated (-4)
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 DEBUG aperture::device_provider: Camera added: Front Camera (V4L2), target-object: Some(49)
Properties {
    "api.v4l2.cap.bus_info": (gchararray) "usb-0000:00:14.0-5",
    "api.v4l2.cap.capabilities": (gchararray) "84a00001",
    "api.v4l2.cap.card": (gchararray) "Front Camera: Front Camera",
    "api.v4l2.cap.device-caps": (gchararray) "04200001",
    "api.v4l2.cap.driver": (gchararray) "uvcvideo",
    "api.v4l2.cap.version": (gchararray) "6.5.7",
    "api.v4l2.path": (gchararray) "/dev/video1",
    "client.id": (gchararray) "33",
    "clock.quantum-limit": (gchararray) "8192",
    "device.api": (gchararray) "v4l2",
    "device.devids": (gchararray) "20737",
    "device.id": (gchararray) "42",
    "device.product.id": (gchararray) "0xb42",
    "device.vendor.id": (gchararray) "0x04f",
    "factory.id": (gchararray) "10",
    "factory.name": (gchararray) "api.v4l2.source",
    "media.class": (gchararray) "Video/Source",
    "media.role": (gchararray) "Camera",
    "node.description": (gchararray) "Front Camera (V4L2)",
    "node.driver": (gchararray) "true",
    "node.name": (gchararray) "v4l2_input.pci-0000_00_14.0-usb-0_5_1.0",
    "node.nick": (gchararray) "Front Camera",
    "node.pause-on-idle": (gchararray) "false",
    "object.id": (gchararray) "49",
    "object.path": (gchararray) "v4l2:/dev/video1",
    "object.serial": (gchararray) "49",
    "priority.session": (gchararray) "990",
}    
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 DEBUG aperture::device_provider: Camera added: Front Camera  Front Camera, target-object: Some(53)
Properties {
    "api.libcamera.location": (gchararray) "external",
    "api.libcamera.path": (gchararray) "\\_SB_.PCI0.XHC_.RHUB.HS05-5:1.0-04f2:b42d",
    "client.id": (gchararray) "33",
    "clock.quantum-limit": (gchararray) "8192",
    "device.api": (gchararray) "libcamera",
    "device.description": (gchararray) "Front Camera: Front Camera",
    "device.id": (gchararray) "45",
    "device.name": (gchararray) "libcamera_device.\\_SB_.PCI0.XHC_.RHUB.HS05-5:1.0-04f2:b42d",
    "device.product.name": (gchararray) "Front Camera: Front Camera",
    "factory.id": (gchararray) "10",
    "factory.name": (gchararray) "api.libcamera.source",
    "media.class": (gchararray) "Video/Source",
    "media.role": (gchararray) "Camera",
    "node.description": (gchararray) "Front Camera  Front Camera",
    "node.driver": (gchararray) "true",
    "node.name": (gchararray) "libcamera_input.__SB_.PCI0.XHC_.RHUB.HS05-5_1.0-04f2_b42d",
    "node.nick": (gchararray) "Front Camera  Front Camera",
    "node.pause-on-idle": (gchararray) "false",
    "object.id": (gchararray) "53",
    "object.path": (gchararray) "libcamera:\\_SB_.PCI0.XHC_.RHUB.HS05-5:1.0-04f2:b42d",
    "object.serial": (gchararray) "53",
    "priority.session": (gchararray) "850",
}    
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: no more input formats
Some("../src/gst/gstpipewiresrc.c(685): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
 ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: no more input formats
Some("../src/gst/gstpipewiresrc.c(685): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
 ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
Internal data stream error.
Some("../libs/gst/base/gstbasesrc.c(3132): gst_base_src_loop (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir:\nstreaming stopped, reason not-negotiated (-4)")    
 DEBUG aperture::viewfinder: Camerabin state succesfully set to NULL    
```
And after turning on v4l2 loopback program (Droidcam):
```ShellSession
$ GST_PLUGIN_SYSTEM_PATH_1_0=/nix/store/v41i6g3fhb9wkqf006ql0y5j5dv68rly-gst-plugins-ugly-1.22.5/lib/gstreamer-1.0 RUST_LOG=snapshot=debug,aperture=debug RUST_BACKTRACE=1 GST_DEBUG=3 snapshot
  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)    
  INFO snapshot::application::imp: Version: 45.0    
  INFO snapshot::application::imp: Datadir: /nix/store/r273hlp4pyq2s7a3iwpg7lc7pgsx8637-snapshot-45.0/share/snapshot    
 DEBUG snapshot::application::imp: Application::startup    
 DEBUG snapshot::application::imp: Application::activate    
 DEBUG aperture::viewfinder::imp: Setup recording    
 DEBUG snapshot::widgets::gallery: Done loading 0 pictures    
 DEBUG snapshot::widgets::gallery: Done loading 0 videos    
 DEBUG aperture::device_provider: Starting device provider with file descriptor: 24    
 DEBUG snapshot::widgets::camera: Device provider started    
 DEBUG aperture::device_provider: Camera added: Dummy video device (0x0000) (V4L2), target-object: Some(51)
Properties {
    "api.v4l2.cap.bus_info": (gchararray) "platform:v4l2loopback-000",
    "api.v4l2.cap.capabilities": (gchararray) "85200003",
    "api.v4l2.cap.card": (gchararray) "Dummy video device (0x0000)",
    "api.v4l2.cap.device-caps": (gchararray) "05200003",
    "api.v4l2.cap.driver": (gchararray) "v4l2 loopback",
    "api.v4l2.cap.version": (gchararray) "6.5.7",
    "api.v4l2.path": (gchararray) "/dev/video0",
    "client.id": (gchararray) "33",
    "clock.quantum-limit": (gchararray) "8192",
    "device.api": (gchararray) "v4l2",
    "device.devids": (gchararray) "20736",
    "device.id": (gchararray) "44",
    "factory.id": (gchararray) "10",
    "factory.name": (gchararray) "api.v4l2.source",
    "media.class": (gchararray) "Video/Source",
    "media.role": (gchararray) "Camera",
    "node.description": (gchararray) "Dummy video device (0x0000) (V4L2)",
    "node.driver": (gchararray) "true",
    "node.name": (gchararray) "v4l2_input._sys_devices_virtual_video4linux_video0",
    "node.nick": (gchararray) "Dummy video device (0x0000)",
    "node.pause-on-idle": (gchararray) "false",
    "object.id": (gchararray) "51",
    "object.path": (gchararray) "v4l2:/dev/video0",
    "object.serial": (gchararray) "51",
    "priority.session": (gchararray) "1000",
}    
0:00:00.666097502 62656 0x7fd870003a90 FIXME                default gstutils.c:4036:gst_pad_create_stream_id_internal:<preview-appsrc:src> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.666382374 62656 0x7fd870003d30 FIXME                default gstutils.c:4036:gst_pad_create_stream_id_internal:<camerasrc-real-src-actual-src-pipewir:src> Creating random stream-id, consider implementing a deterministic way of creating a stream-id
0:00:00.757367760 62656 0x7fd804004150 WARN             pipewiresrc gstpipewiresrc.c:685:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: can't negotiate buffers on port
0:00:00.757561301 62656 0x7fd804004150 WARN             pipewiresrc gstpipewiresrc.c:685:on_state_changed:<camerasrc-real-src-actual-src-pipewir> error: stream error: can't negotiate buffers on port
0:00:00.761120651 62656 0x7fd870003d30 WARN                GST_PADS gstpad.c:4361:gst_pad_peer_query:<src-crop:src> could not send sticky events
0:00:00.761702137 62656 0x7fd870003d30 WARN                 basesrc gstbasesrc.c:3132:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: Internal data stream error.
0:00:00.761736422 62656 0x7fd870003d30 WARN                 basesrc gstbasesrc.c:3132:gst_base_src_loop:<camerasrc-real-src-actual-src-pipewir> error: streaming stopped, reason not-negotiated (-4)
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 DEBUG aperture::device_provider: Camera added: Front Camera (V4L2), target-object: Some(49)
Properties {
    "api.v4l2.cap.bus_info": (gchararray) "usb-0000:00:14.0-5",
    "api.v4l2.cap.capabilities": (gchararray) "84a00001",
    "api.v4l2.cap.card": (gchararray) "Front Camera: Front Camera",
    "api.v4l2.cap.device-caps": (gchararray) "04200001",
    "api.v4l2.cap.driver": (gchararray) "uvcvideo",
    "api.v4l2.cap.version": (gchararray) "6.5.7",
    "api.v4l2.path": (gchararray) "/dev/video1",
    "client.id": (gchararray) "33",
    "clock.quantum-limit": (gchararray) "8192",
    "device.api": (gchararray) "v4l2",
    "device.devids": (gchararray) "20737",
    "device.id": (gchararray) "42",
    "device.product.id": (gchararray) "0xb42",
    "device.vendor.id": (gchararray) "0x04f",
    "factory.id": (gchararray) "10",
    "factory.name": (gchararray) "api.v4l2.source",
    "media.class": (gchararray) "Video/Source",
    "media.role": (gchararray) "Camera",
    "node.description": (gchararray) "Front Camera (V4L2)",
    "node.driver": (gchararray) "true",
    "node.name": (gchararray) "v4l2_input.pci-0000_00_14.0-usb-0_5_1.0",
    "node.nick": (gchararray) "Front Camera",
    "node.pause-on-idle": (gchararray) "false",
    "object.id": (gchararray) "49",
    "object.path": (gchararray) "v4l2:/dev/video1",
    "object.serial": (gchararray) "49",
    "priority.session": (gchararray) "990",
}    
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 DEBUG aperture::device_provider: Camera added: Front Camera  Front Camera, target-object: Some(53)
Properties {
    "api.libcamera.location": (gchararray) "external",
    "api.libcamera.path": (gchararray) "\\_SB_.PCI0.XHC_.RHUB.HS05-5:1.0-04f2:b42d",
    "client.id": (gchararray) "33",
    "clock.quantum-limit": (gchararray) "8192",
    "device.api": (gchararray) "libcamera",
    "device.description": (gchararray) "Front Camera: Front Camera",
    "device.id": (gchararray) "45",
    "device.name": (gchararray) "libcamera_device.\\_SB_.PCI0.XHC_.RHUB.HS05-5:1.0-04f2:b42d",
    "device.product.name": (gchararray) "Front Camera: Front Camera",
    "factory.id": (gchararray) "10",
    "factory.name": (gchararray) "api.libcamera.source",
    "media.class": (gchararray) "Video/Source",
    "media.role": (gchararray) "Camera",
    "node.description": (gchararray) "Front Camera  Front Camera",
    "node.driver": (gchararray) "true",
    "node.name": (gchararray) "libcamera_input.__SB_.PCI0.XHC_.RHUB.HS05-5_1.0-04f2_b42d",
    "node.nick": (gchararray) "Front Camera  Front Camera",
    "node.pause-on-idle": (gchararray) "false",
    "object.id": (gchararray) "53",
    "object.path": (gchararray) "libcamera:\\_SB_.PCI0.XHC_.RHUB.HS05-5:1.0-04f2:b42d",
    "object.serial": (gchararray) "53",
    "priority.session": (gchararray) "850",
}    
 ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
 ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: can't negotiate buffers on port
Some("../src/gst/gstpipewiresrc.c(685): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
 ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
stream error: can't negotiate buffers on port
Some("../src/gst/gstpipewiresrc.c(685): on_state_changed (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")    
 ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir")
Internal data stream error.
Some("../libs/gst/base/gstbasesrc.c(3132): gst_base_src_loop (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:camerasrc/GstAutoVideoSrc:camerasrc-real-src/GstPipeWireSrc:camerasrc-real-src-actual-src-pipewir:\nstreaming stopped, reason not-negotiated (-4)")    
 DEBUG aperture::viewfinder: Camerabin state succesfully set to NULL    
```
Cheese does display camera output.

cc @bobby285271

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261217
