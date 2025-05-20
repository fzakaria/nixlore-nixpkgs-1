From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Tue, 20 May 2025 19:24:22 +0000
Message-ID: <407629.c2895578088@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2895578088
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As to packages requiring the hook:
```bash
nix-locate -t d --at-root -w --minimal -r '/(etc|lib)/udev/rules.d'
```

The following packages would be affected:
```
zsa-udev-rules.out					linuxKernel.packages.linux_libre.openrazer.out		indi-3rdparty.indi-orion-ssg3.out
(zsnes.out)						linuxKernel.packages.linux_6_1.openrazer.out		indilib.out
zfs.out							linuxKernel.packages.linux_xanmod.openrazer.out		indi-full.out
zfs_2_2.out						linuxKernel.packages.linux_ham.openrazer.out		indi-3rdparty.indi-webcam.out
yubikey-personalization.out				linuxKernel.packages.linux_zen.openrazer.out		indi-3rdparty.indi-weewx-json.out
xpra.out						linuxKernel.packages.linux_xanmod_stable.openrazer.out	infnoise.out
xr-hardware.out						openocd-rp2040.out					inkscape-extensions.silhouette.out
xfel.out						linuxKernel.packages.linux_6_14.openrazer.out		imsprog.out
xe-guest-utilities.out					linuxKernel.packages.linux_lqx.openrazer.out		indi-3rdparty.indi-gpsd.out
xf86_input_wacom.out					openocd.out						(indi-3rdparty.indi-fli.out)
xorg.xf86inputvmmouse.out				linuxKernel.packages.linux_6_6.openrazer.out		(indi-3rdparty.indi-apogee.out)
wooting-udev-rules.out					linuxKernel.packages.linux_5_10_hardened.openrazer.out	incus-lts.agent_loader
(wine.out)						linuxKernel.packages.linux_6_13_hardened.openrazer.out	incus.agent_loader
wch-isp.out						openobex.out						indi-3rdparty.indi-armadillo-platypus.out
waagent.out						linuxKernel.packages.linux_5_15.openrazer.out		indi-3rdparty.indi-aagcloudwatcher-ng.out
vial.out						linuxKernel.packages.linux_6_1_hardened.openrazer.out	indi-3rdparty.indi-gpio.out
via.out							linuxKernel.packages.linux_5_15_hardened.openrazer.out	indi-3rdparty.indi-aok.out
uvcdynctrl.out						linuxKernel.packages.linux_6_6_hardened.openrazer.out	indi-3rdparty.indi-avalonud.out
v4l-utils.out						openhantek6022.out					indi-3rdparty.indi-avalon.out
upower.out						opencbm.out						indi-3rdparty.indi-dsi.out
usb-modeswitch-data.out					openambit.out						indi-3rdparty.indi-astarbox.out
usb-blaster-udev-rules.out				openiscsi.out						indi-3rdparty.indi-celestronaux.out
usbmuxd2.out						open-vm-tools.out					indi-3rdparty.indi-bresserexos2.out
usbrelayd.out						open-vm-tools-headless.out				indi-3rdparty.indi-apogee.out
usbkvm.out						(ocf-resource-agents.out)				indi-3rdparty.indi-ffmv.out
usbmuxd.out						linuxKernel.packages.linux_6_12.nxp-pn5xx.out		indi-3rdparty.indi-duino.out
usbsdmux.out						linuxKernel.packages.linux_5_15.nxp-pn5xx.out		indi-3rdparty.indi-fishcamp.out
uuu.out							linuxKernel.packages.linux_xanmod_stable.nxp-pn5xx.out	indi-3rdparty.indi-gphoto.out
ubertooth.out						linuxKernel.packages.linux_xanmod.nxp-pn5xx.out		indi-3rdparty.indi-eqmod.out
udisks.out						linuxKernel.packages.linux_hardened.nxp-pn5xx.out	indi-3rdparty.indi-gige.out
uhd.out							linuxKernel.packages.linux_6_13.nxp-pn5xx.out		indi-3rdparty.indi-fli.out
tsduck.out						linuxKernel.packages.linux_libre.nxp-pn5xx.out		indi-3rdparty.indi-beefocus.out
trezor-udev-rules.out					linuxKernel.packages.linux_6_1.nxp-pn5xx.out		(indi-3rdparty.indi-fishcamp.out)
tiscamera.out						linuxKernel.packages.linux_6_1_hardened.nxp-pn5xx.out	utsushi.out
tlp.out							linuxKernel.packages.linux_5_4.nxp-pn5xx.out		iio-sensor-proxy.out
torzu.out						linuxKernel.packages.linux_zen.nxp-pn5xx.out		huion-switcher.out
thunderbolt.out						linuxKernel.packages.linux_6_14.nxp-pn5xx.out		hplip.out
tiny-dfr.out						linuxKernel.packages.linux_5_15_hardened.nxp-pn5xx.out	headsetcontrol.out
systemd.out						linuxKernel.packages.linux_lqx.nxp-pn5xx.out		heimdall.out
systemdMinimal.out					linuxKernel.packages.linux_5_10_hardened.nxp-pn5xx.out	heimdall-gui.out
system-config-printer.out				linuxKernel.packages.linux_ham.nxp-pn5xx.out		hdapsd.out
systemdUkify.out					linuxKernel.packages.linux_6_13_hardened.nxp-pn5xx.out	(heroic.out)
suyu.out						linuxKernel.packages.linux_6_6_hardened.nxp-pn5xx.out	handheld-daemon.out
swayosd.out						nxpmicro-mfgtools.out					hackrf.out
supergfxctl.out						numworks-udev-rules.out					gummy.out
super-slicer-beta.out					nut.out							gradm.out
super-slicer.out					nvme-cli.out						gpsd.out
sunshine.out						linuxKernel.packages.linux_6_6.nxp-pn5xx.out		google-guest-configs.out
steam-devices-udev-rules.out				ns-usbloader.out					google-compute-engine.out
stlink-gui.out						nitrokey-udev-rules.out					goxlr-utility.out
stlink.out						nfs-utils.out						gobi_loader.out
streamcontroller.out					networkmanager.out					gnome-settings-daemon46.out
streamdeck-ui.out					mutter46.out						gnome-settings-daemon.out
stratisd.out						mutter.out						gmobile.out
stratisd.initrd						multipath-tools.out					glasgow.out
(steam-fhsenv-without-steam.out)			mouse-actions-gui.out					gfs2-utils.out
(steam-run-free.out)					mouse-actions.out					gdm.out
speakersafetyd.out					mouse_m908.out						g810-led.out
sparrow-unwrapped.out					moolticute.udev						game-devices-udev-rules.out
solo2-cli.out						modemmanager.out					fuse3.udev
solaar.out						(mkosi.out)						foo2zjs.out
solaar.udev						minipro.out						footswitch.out
(sparrow.out)						meletrix-udev-rules.out					flashprog.out
soapysdr-with-plugins.out				media-player-info.out					flashrom.out
python312Packages.soapysdr-with-plugins.out		mdevctl.out						feedbackd.out
python313Packages.soapysdr-with-plugins.out		mdadm.out						ffado-mixer.out
snagboot.out						mate.mate-settings-daemon.out				ffado.out
sc-controller.out					m33-linux.out						eudev.out
sane-backends.out					luminance.out						epsonscan2.out
rust-streamdeck.out					lvm2_vdo.out						em100.out
rwedid.out						lvm2_dmeventd.out					elogind.out
rtl_fm_streamer.out					lvm2.out						eg25-manager.out
rtl-sdr.out						(lutris-free.out)					edgetx.out
rtl-sdr-librtlsdr.out					ltunify.out						ecpdap.out
rtl-sdr-osmocom.out					lm4flash.out						easypdkprog.out
rpcs3.out						linuxConsoleTools.out					drbd.out
roccat-tools.out					liquidctl.out						dsview.out
rkdeveloptool-pine64.out				linux-gpib.out						dolphin-emu.out
rfkill_udev.out						limesuiteWithGui.out					dolphin-emu-primehack.out
rdma-core.out						limesuite.out						dmrconfig.out
quark-goldleaf.out					light.out						direwolf.out
qmk-udev-rules.out					libwebcam.out						digitalbitbox.out
qlcplus.out						libwacom-surface.out					dediprog-sf100.out
qFlipper.out						libwacom.out						deepin.dde-daemon.out
qdmr.out						libsigrok.out						ddcutil.out
python313Packages.seabreeze.out				libticables2.out					(dduper.out)
python313Packages.sigrok.out				libuldaq.out						dataexplorer.out
python313Packages.py3buddy.out				libpsm2.out						cutecapture.out
python313Packages.openant.out				libinput.out						(cura-appimage.out)
python313Packages.liquidctl.out				libirecovery.out					cpu-energy-meter.out
python313Packages.google-compute-engine.out		libjaylink.out						colord.out
python313Packages.busylight-for-humans.out		libmtp.out						comedilib.out
python312Packages.sigrok.out				libnitrokey.out						cm-rgb.out
python312Packages.seabreeze.out				libfprint.out						ckb-next.out
python312Packages.rfcat.out				libfprint-tod.out					chrysalis.out
rivalcfg.out						libftdi1.out						ccid.out
python312Packages.py3buddy.out				libfido2.out						cc-tool.out
persistent-evdev.out					libgphoto2.out						casync.out
python312Packages.openant.out				libgpod.out						btrfs-progs.out
python312Packages.busylight-for-humans.out		libiio.out						brillo.out
boxflat.out						python313Packages.libiio.out				brltty.out
pulseaudioFull.out					libedgetpu.out						brightnessctl.out
pulseaudio.out						libbladeRF.out						bolt.out
proxmark3.out						ledger-udev-rules.out					(bottles.out)
prusa-slicer.out					k40-whisperer.out					bmputil.out
projecteur.out						joycond.out						bluez.out
polar.out						ipp-usb.out						bluez-experimental.out
platformio-core.udev					iptsd.out						libsForQt5.bluez-qt.bin
libsForQt5.plasma-remotecontrollers.out			ipad_charge.out						bitbox.out
pipewire.out						input-remapper.out					bitbox-bridge.out
picotool.out						inputmodule-control.out					bcache-tools.out
picoprobe-udev-rules.out				indi-3rdparty.indi-sx.out				bazecor.out
phodav.out						indi-3rdparty.indi-talon6.out				bcachefs-tools.out
pcmciaUtils.out						indi-3rdparty.indi-nexdome.out				autorandr.out
oversteer.out						indi-3rdparty.indi-mgen.out				asusctl.out
orbuculum.out						indi-3rdparty.indi-nut.out				asdbctl.out
openterface-qt.out					indi-3rdparty.indi-maxdomeii.out			(artisan.out)
opentabletdriver.out					indi-3rdparty.indi-gpsnmea.out				argyllcms.out
opentx.out						indi-3rdparty.indi-shelyak.out				apio-udev-rules.out
openswitcher.out					indi-3rdparty.indi-limesdr.out				antimicrox.out
openrgb.out						indi-3rdparty.indi-rtklib.out				android-udev-rules.out
openrgb-with-all-plugins.out				indi-3rdparty.indi-starbook-ten.out			alsa-utils.out
linuxKernel.packages.linux_6_12.openrazer.out		indi-3rdparty.indi-rolloffino.out			amazon-ec2-net-utils.out
linuxKernel.packages.linux_hardened.openrazer.out	indi-3rdparty.indi-ocs.out				amazon-ec2-utils.out
linuxKernel.packages.linux_6_13.openrazer.out		indi-3rdparty.indi-starbook.out				airspy.out
linuxKernel.packages.linux_5_4.openrazer.out		indi-3rdparty.indi-nightscape.out			acpilight.out
```
