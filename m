From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `digikam` is broken on `nixos-unstable`
Date: Tue, 03 Sep 2024 07:30:31 +0000
Message-ID: <339193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339193
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching `digikam` using `nix shell unstable#digikam -c digikam`, the application crashes (see below). Using `nix shell nixpkgs#digikam -c digikam` works fine.


```
❯ nix shell unstable#digikam -c digikam
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: qt5gtk2, qt6gtk2, gtk2, Windows, Fusion
Fontconfig error: "/etc/fonts/fonts.conf", line 5: not well-formed (invalid token)
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
qt.dbus.integration: QDBusConnection: name 'org.freedesktop.UDisks2' had owner '' but we thought it was ':1.299'
qt.core.qobject.connect: QObject::connect: No such signal Solid::Backends::Fstab::FstabStorageAccess::repairRequested(QString)
qt.core.qobject.connect: QObject::connect: No such signal Solid::Backends::Fstab::FstabStorageAccess::repairDone(Solid::ErrorType, QVariant, QString)
digikam.general: DK_PLUGIN_PATH env.variable detected. We will use it to load plugin...
Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/bin/qtwebengine_dictionaries'
[0903/082550.478701:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/p610ybx1pp15lnxxdggm3nmaq31whnvi-attr-2.5.2/lib/libattr.so.1.1.2502
  Error: Success
[0903/082550.478720:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/gda8zjgw0s8zzg5ijza7p12zf5c4b0b0-acl-2.3.2/lib/libacl.so.1.1.2302
  Error: Success
[0903/082550.478725:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w4l5lfzns1q2x6g5jah7491bd1jfac8j-gdk-pixbuf-2.42.12/lib/libgdk_pixbuf-2.0.so.0.4200.12
  Error: Success
[0903/082550.478729:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/9sfla3mgri1hkyqw4kfbi0pfjkhzwvbi-libXt-1.3.0/lib/libXt.so.6.0.0
  Error: Success
[0903/082550.478733:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/jwmv940i3klg75mx5l9kj3qkcb9hgjgj-libjpeg-turbo-3.0.3/lib/libjpeg.so.62.4.0
  Error: Success
[0903/082550.478737:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_dnn.so.4.9.0
  Error: Success
[0903/082550.478741:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/ixvmb3lg15ldad7jfxfvimfq9lq8s3bk-xcb-util-keysyms-0.4.1/lib/libxcb-keysyms.so.1.0.0
  Error: Success
[0903/082550.478745:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/wfml6h84mna7sw9f6v7z0l60f4faxk8w-zlib-1.3.1/lib/libz.so.1.3.1
  Error: Success
[0903/082550.478748:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_calib3d.so.4.9.0
  Error: Success
[0903/082550.478752:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/bq56lx7n7nxjjr8pcjf7c87d72b3wcp9-openexr-2.5.10/lib/libHalf-2_5.so.25.0.7
  Error: Success
[0903/082550.478756:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/qrl0njgcfcsf0rnq0nzpsr1s3613gz0d-libwebp-1.4.0/lib/libwebp.so.7.1.9
  Error: Success
[0903/082550.478759:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/6zd2053j8jlv6qw4dzlf9g3qwqxhqx19-libtiff-4.6.0/lib/libtiff.so.6.0.2
  Error: Success
[0903/082550.478763:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/jq0yr9pdmsrbc8j1g073p94xbvmcy70w-qtdeclarative-6.7.2/lib/libQt6Qml.so.6.7.2
  Error: Success
[0903/082550.478767:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/f8jrqg9mj42rhabxfsr4jcs5m4vgs821-knotifyconfig-6.5.0/lib/libKF6NotifyConfig.so.6.5.0
  Error: Success
[0903/082550.478771:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/bq56lx7n7nxjjr8pcjf7c87d72b3wcp9-openexr-2.5.10/lib/libImath-2_5.so.25.0.7
  Error: Success
[0903/082550.478775:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_flann.so.4.9.0
  Error: Success
[0903/082550.478779:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_objdetect.so.4.9.0
  Error: Success
[0903/082550.478782:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/jq0yr9pdmsrbc8j1g073p94xbvmcy70w-qtdeclarative-6.7.2/lib/libQt6Quick.so.6.7.2
  Error: Success
[0903/082550.478786:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/17ligilsrswqnrfdvv0al2mvqpvlcr96-pango-1.52.2/lib/libpangocairo-1.0.so.0.5200.2
  Error: Success
[0903/082550.478789:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/9vllv8z6ynavf5vi2qz53c5pqb20kxs8-bzip2-1.0.8/lib/libbz2.so.1.0.8
  Error: Success
[0903/082550.478792:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_ml.so.4.9.0
  Error: Success
[0903/082550.478796:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2
  Error: Success
[0903/082550.478800:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Concurrent.so.6.7.2
  Error: Success
[0903/082550.478803:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libavutil.so.59.8.100
  Error: Success
[0903/082550.478807:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/kjfpvk6k2ap5nczjd1l4g0kdsxrkc0ll-qtmultimedia-6.7.2/lib/libQt6MultimediaWidgets.so.6.7.2
  Error: Success
[0903/082550.478810:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_features2d.so.4.9.0
  Error: Success
[0903/082550.478813:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libavformat.so.61.1.100
  Error: Success
[0903/082550.478817:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/966vq3bp9pjzl6s50jl838gcirslrhdb-xz-5.6.2/lib/liblzma.so.5.6.2
  Error: Success
[0903/082550.478820:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/pff1zw34dsagywwhgrky8mfbdwq18cb8-libpng-apng-1.6.43/lib/libpng16.so.16.43.0
  Error: Success
[0903/082550.478824:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/phw0qrmby3xniscy7q993127g3vlxkk0-opencv-4.9.0/lib/libopencv_imgcodecs.so.4.9.0
  Error: Success
[0903/082550.478827:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6PrintSupport.so.6.7.2
  Error: Success
[0903/082550.478831:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libavfilter.so.10.1.100
  Error: Success
[0903/082550.478835:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/d1qx48xdxdik843jxqmka631zpsqp2aa-qtsvg-6.7.2/lib/libQt6SvgWidgets.so.6.7.2
  Error: Success
[0903/082550.478839:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/yvzgpzlqyabi6rkciqpl5lgaml30c1as-fontconfig-2.15.0-lib/lib/libfontconfig.so.1.12.1
  Error: Success
[0903/082550.478843:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/7mpsgh9ddzic5yjcbdmbsgi1z4p6jijx-qtpositioning-6.7.2/lib/libQt6Positioning.so.6.7.2
  Error: Success
[0903/082550.478847:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/rjz5nz3i3d7683d7rdhn9bj11dv7kb89-qtwebchannel-6.7.2/lib/libQt6WebChannel.so.6.7.2
  Error: Success
[0903/082550.478850:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libavcodec.so.61.3.100
  Error: Success
[0903/082550.478854:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libdl.so.2
  Error: Success
[0903/082550.478858:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/0rrkf6rysbrf18iwcwbklv61yp51krsj-libXext-1.3.6/lib/libXext.so.6.4.0
  Error: Success
[0903/082550.478862:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6OpenGL.so.6.7.2
  Error: Success
[0903/082550.478865:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/jq0yr9pdmsrbc8j1g073p94xbvmcy70w-qtdeclarative-6.7.2/lib/libQt6QmlModels.so.6.7.2
  Error: Success
[0903/082550.478869:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libc.so.6
  Error: Success
[0903/082550.478873:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6.0.32
  Error: Success
[0903/082550.478876:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/mvm1vjfn504q05f3fbdbvzw4pxk0s24d-libSM-1.2.4/lib/libSM.so.6.0.1
  Error: Success
[0903/082550.478880:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineWidgets.so.6.7.2
  Error: Success
[0903/082550.478884:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/0cvvr1fq7qmj52yzxnhkvm6mfj0pf182-libusb-1.0.27/lib/libusb-1.0.so.0.4.0
  Error: Success
[0903/082550.478888:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/sdcwrv6kdyd10v49hlx3yin5l1bjcdkh-libgphoto2-2.5.31/lib/libgphoto2.so.6.3.0
  Error: Success
[0903/082550.478892:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libswresample.so.5.1.100
  Error: Success
[0903/082550.478896:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libswscale.so.8.1.100
  Error: Success
[0903/082550.478900:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Core.so.6.7.2
  Error: Success
[0903/082550.478904:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/bq56lx7n7nxjjr8pcjf7c87d72b3wcp9-openexr-2.5.10/lib/libIlmThread-2_5.so.25.0.7
  Error: Success
[0903/082550.478908:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/bq56lx7n7nxjjr8pcjf7c87d72b3wcp9-openexr-2.5.10/lib/libIexMath-2_5.so.25.0.7
  Error: Success
[0903/082550.478911:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/qrl0njgcfcsf0rnq0nzpsr1s3613gz0d-libwebp-1.4.0/lib/libwebpmux.so.3.1.0
  Error: Success
[0903/082550.478915:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/fipb0wpp5zaa3m7fw9c1nb42vz9grik0-ffmpeg-7.0.2-lib/lib/libavdevice.so.61.1.100
  Error: Success
[0903/082550.478919:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libgomp.so.1.0.0
  Error: Success
[0903/082550.478923:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libm.so.6
  Error: Success
[0903/082550.478927:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Gui.so.6.7.2
  Error: Success
[0903/082550.478931:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/qrl0njgcfcsf0rnq0nzpsr1s3613gz0d-libwebp-1.4.0/lib/libwebpdemux.so.2.0.15
  Error: Success
[0903/082550.478935:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/89f5a522ykhjrynx9x9zj6y6p47acf5k-brotli-1.1.0-lib/lib/libbrotlidec.so.1.1.0
  Error: Success
[0903/082550.478938:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6DBus.so.6.7.2
  Error: Success
[0903/082550.478942:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Widgets.so.6.7.2
  Error: Success
[0903/082550.478946:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/3ilxy06yvz70vg6ld86kyjr6qb248vd6-gcc-13.3.0-libgcc/lib/libgcc_s.so.1
  Error: Success
[0903/082550.478950:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/jz5imlpjk5a01224mimn6bsp9v0wrlgb-libglvnd-1.7.0/lib/libOpenGL.so.0.0.0
  Error: Success
[0903/082550.478954:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Network.so.6.7.2
  Error: Success
[0903/082550.478957:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/am2c6s2ax7237rz75m3i1fdi20ybw87n-kconfig-6.5.0/lib/libKF6ConfigCore.so.6.5.0
  Error: Success
[0903/082550.478961:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/am2c6s2ax7237rz75m3i1fdi20ybw87n-kconfig-6.5.0/lib/libKF6ConfigGui.so.6.5.0
  Error: Success
[0903/082550.478965:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/j5qqdlia0vbqbszbf3m4p3z6v6vcx224-solid-6.5.0/lib/libKF6Solid.so.6.5.0
  Error: Success
[0903/082550.478969:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/2pfw9wy9rqglf6d5rfvn5hvz4klswl7g-kwidgetsaddons-6.5.0/lib/libKF6WidgetsAddons.so.6.5.0
  Error: Success
[0903/082550.478973:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/jz5imlpjk5a01224mimn6bsp9v0wrlgb-libglvnd-1.7.0/lib/libGLX.so.0.0.0
  Error: Success
[0903/082550.478977:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Xml.so.6.7.2
  Error: Success
[0903/082550.478980:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/99nyrf66qx2cdwnnfqcwvcn5hif3sm5v-ki18n-6.5.0/lib/libKF6I18n.so.6.5.0
  Error: Success
[0903/082550.478984:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/7729mwlp4arr94jc8js0pww41dd4rsxk-kcompletion-6.5.0/lib/libKF6Completion.so.6.5.0
  Error: Success
[0903/082550.478987:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/bxbp5qmqh120yk7dz4d26p4m14im1f0q-kcoreaddons-6.5.0/lib/libKF6CoreAddons.so.6.5.0
  Error: Success
[0903/082550.478991:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/iy51jdbd7afly8q9bs9d0mwg48bijz61-kio-6.5.0/lib/libKF6KIOCore.so.6.5.0
  Error: Success
[0903/082550.478994:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/zaybqfc1xr9qp05r37nw0rqmsql91rx5-libX11-1.8.10/lib/libX11.so.6.4.0
  Error: Success
[0903/082550.478998:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamcore.so.8.4.0
  Error: Success
[0903/082550.479001:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/c6sw3wx32kav9r5s9lq2lj8x5bxxjy1s-liblqr-1-0.4.2/lib/liblqr-1.so.0.3.2
  Error: Success
[0903/082550.479005:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/0fnb6g07y484cpl191vkf40f3zlfmv64-libjxl-0.10.3/lib/libjxl_threads.so.0.10.3
  Error: Success
[0903/082550.479009:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/1yd9pg2a9vi59sln12x2fd68ff58spz1-kservice-6.5.0/lib/libKF6Service.so.6.5.0
  Error: Success
[0903/082550.479012:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/cnfdyjlihcdsg00nnmrmx0cxz1j7f8jv-kwindowsystem-6.5.0/lib/libKF6WindowSystem.so.6.5.0
  Error: Success
[0903/082550.479016:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/iy51jdbd7afly8q9bs9d0mwg48bijz61-kio-6.5.0/lib/libKF6KIOGui.so.6.5.0
  Error: Success
[0903/082550.479023:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/9pmyyr9ka7nzhv1fpp7c9kpnr41wsfz0-kconfigwidgets-6.5.0/lib/libKF6ConfigWidgets.so.6.5.0
  Error: Success
[0903/082550.479027:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamdatabase.so.8.4.0
  Error: Success
[0903/082550.479031:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/sdcwrv6kdyd10v49hlx3yin5l1bjcdkh-libgphoto2-2.5.31/lib/libgphoto2_port.so.12.2.0
  Error: Success
[0903/082550.479035:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libpthread.so.0
  Error: Success
[0903/082550.479038:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/iy51jdbd7afly8q9bs9d0mwg48bijz61-kio-6.5.0/lib/libKF6KIOWidgets.so.6.5.0
  Error: Success
[0903/082550.479042:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/b3h3sc5kp7710420zfgn1iifppldi3gh-imagemagick-7.1.1-37/lib/libMagickWand-7.Q16HDRI.so.10.0.1
  Error: Success
[0903/082550.479046:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/b3h3sc5kp7710420zfgn1iifppldi3gh-imagemagick-7.1.1-37/lib/libMagickCore-7.Q16HDRI.so.10.0.1
  Error: Success
[0903/082550.479049:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/7inc7kyq3b68g8c2vrv6cll7j5psszky-kcolorscheme-6.5.0/lib/libKF6ColorScheme.so.6.5.0
  Error: Success
[0903/082550.479052:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/bxp6asc06zi875vlprqb83x2vhknvmcs-kxmlgui-6.5.0/lib/libKF6XmlGui.so.6.5.0
  Error: Success
[0903/082550.479054:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamgui.so.8.4.0
  Error: Success
[0903/082550.479057:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/rhszqshrydq5314ir6c8wdgklkkhw4l8-kjobwidgets-6.5.0/lib/libKF6JobWidgets.so.6.5.0
  Error: Success
[0903/082550.479059:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/l8c40vzamx2aliw2ckyssww25v5b3d47-kiconthemes-6.5.0/lib/libKF6IconThemes.so.6.5.0
  Error: Success
[0903/082550.479062:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/l8c40vzamx2aliw2ckyssww25v5b3d47-kiconthemes-6.5.0/lib/libKF6IconWidgets.so.6.5.0
  Error: Success
[0903/082550.479065:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/w85jx4jpagicbhv0fcqrjykxkynjrg4h-qtbase-6.7.2/lib/libQt6Sql.so.6.7.2
  Error: Success
[0903/082550.479067:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/b3h3sc5kp7710420zfgn1iifppldi3gh-imagemagick-7.1.1-37/lib/libMagick++-7.Q16HDRI.so.5.0.0
  Error: Success
[0903/082550.479070:WARNING:stack_trace_posix.cc(879)] Failed to open file: /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/ld-linux-x86-64.so.2
  Error: Success
[0903/082550.479282:ERROR:resource_bundle.cc(1025)] Failed to load /nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/resources/qtwebengine_resources_100p.pak
Some features may not be available.
[0903/082550.479286:ERROR:resource_bundle.cc(1025)] Failed to load /nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/resources/qtwebengine_resources_200p.pak
Some features may not be available.
[0903/082550.479289:ERROR:resource_bundle.cc(1025)] Failed to load /nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/resources/qtwebengine_resources.pak
Some features may not be available.
[0903/082550.479318:ERROR:resource_bundle_qt.cpp(91)] failed to load locale.pak
[0903/082550.479321:ERROR:resource_bundle_qt.cpp(92)] Check failed: false.
[410572:410572:0903/082550.479348:FATAL:sandbox_host_linux.cc(36)] Check failed: socketpair(AF_UNIX, SOCK_SEQPACKET, 0, fds) == 0.
#0 0x7f0e09a554a5 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x50554a4)
#1 0x7f0e09a3ce06 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x503ce05)
#2 0x7f0e09955a70 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x4f55a6f)
#3 0x7f0e09957361 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x4f57360)
#4 0x7f0e0995cd1a (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x4f5cd19)
#5 0x7f0e08a00351 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x4000350)
#6 0x7f0e091935d6 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x47935d5)
#7 0x7f0e055ff7ee (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0xbff7ed)
#8 0x7f0e056011bc (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0xc011bb)
#9 0x7f0e055de139 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0xbde138)
#10 0x7f0e0993e886 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x4f3e885)
#11 0x7f0e0993f924 (/nix/store/hmda5h53k1y356gj0m63nd47bx91251a-qtwebengine-6.7.2/lib/libQt6WebEngineCore.so.6.7.2+0x4f3f923)
#12 0x7f0e19dc7bdb (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamgui.so.8.4.0+0x3c7bda)
#13 0x7f0e19dd9b92 (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamgui.so.8.4.0+0x3d9b91)
#14 0x7f0e19db5fff (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamgui.so.8.4.0+0x3b5ffe)
#15 0x7f0e19cbac03 (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamgui.so.8.4.0+0x2bac02)
#16 0x7f0e19ca6d2d (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/lib/libdigikamgui.so.8.4.0+0x2a6d2c)
#17 0x0000004071b2 (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/bin/.digikam-wrapped+0x4071b1)
#18 0x7f0e1483314e (/nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libc.so.6+0x2a14d)
#19 0x7f0e14833209 (/nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libc.so.6+0x2a208)
#20 0x0000004080a5 (/nix/store/f46rrmszfbcrxpvxrgp0ja5vv0nd2m0s-digikam-8.4.0/bin/.digikam-wrapped+0x4080a4)

zsh: trace trap (core dumped)  nix shell unstable#digikam -c digikam
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell unstable#digikam -c digikam`

### Expected behavior
Expected the app to launch

### Notify maintainers

@eclairevoyant (sorry if you're the wrong person, I just saw you've worked on this recently!)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.11 (Vicuna), 24.11.20240831.12228ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339193
