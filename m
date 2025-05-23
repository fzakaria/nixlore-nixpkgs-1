From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Fri, 23 May 2025 10:28:01 +0000
Message-ID: <408577.c2903992997@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2903992997
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/d660eb61-6be1-4dbb-a1e2-2dc23826e5a1)
The netgen menu does open, HOWEVER: Hitting apply results in a real nasty segfault:
```
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x41470) [0x7f4a57071470]
#1  0x7f4923b28323 in netgen::OCCGeometry::GetEdge(TopoDS_Shape const&) const from /nix/store/wldkbf7csbf8sdxq61slfpx17y65l8ih-netgen-6.2.2501/lib/libnglib.so+0x23
#2  0x7f4923b1e496 in netgen::OCCSetLocalMeshSize(netgen::OCCGeometry const&, netgen::Mesh&, netgen::MeshingParameters const&, netgen::OCCParameters const&) from /nix/store/wldkbf7csbf8sdxq61slfpx17y65l8ih-netgen-6.2.2501/lib/libnglib.so+0xc26
#3  0x7f49239f784d in netgen::NetgenGeometry::GenerateMesh(std::shared_ptr<netgen::Mesh>&, netgen::MeshingParameters&) from /nix/store/wldkbf7csbf8sdxq61slfpx17y65l8ih-netgen-6.2.2501/lib/libnglib.so+0x63d
#4  0x7f4980e65e87 in netgen::OCCGenerateMesh(netgen::OCCGeometry&, std::shared_ptr<netgen::Mesh>&, netgen::MeshingParameters&) from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/libNETGENPlugin.so+0x27
#5  0x7f4980e5acb1 in NETGENPlugin_Mesher::Compute() from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/libNETGENPlugin.so+0x391
#6  0x7f4980f7efac in Fem::FemMeshShapeNetgenObject::execute() from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/Fem.so+0x17c
#7  0x7f491dfbf9d0 in FemGui::TaskDlgMeshShapeNetgen::clicked(int) from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/FemGui.so+0x70
#8  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0x334cde) [0x7f4a57a30cde]
#9  0x7f4a586c227f in QDialogButtonBox::clicked(QAbstractButton*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x3f
#10  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5(+0x31b971) [0x7f4a586c2971]
#11  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0x334cb2) [0x7f4a57a30cb2]
#12  0x7f4a58611ce2 in QAbstractButton::clicked(bool) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x42
#13  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5(+0x26afda) [0x7f4a58611fda]
#14  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5(+0x26c925) [0x7f4a58613925]
#15  0x7f4a58613b74 in QAbstractButton::mouseReleaseEvent(QMouseEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x134
#16  0x7f4a5855bb98 in QWidget::event(QEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x298
#17  0x7f4a585184ce in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x7e
#18  0x7f4a58520899 in QApplication::notify(QObject*, QEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x13b9
#19  0x7f4a5b4f18f8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#20  0x7f4a579f57d8 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5+0x128
#21  0x7f4a5851e91e in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x1be
#22  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5(+0x1cf0f6) [0x7f4a585760f6]
#23  /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5(+0x1d266f) [0x7f4a5857966f]
#24  0x7f4a585184ce in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Widgets.so.5+0x7e
#25  0x7f4a5b4f18f8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#26  0x7f4a579f57d8 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5+0x128
#27  0x7f4a57e21383 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Gui.so.5+0x923
#28  0x7f4a57df1574 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Gui.so.5+0xb4
#29  /nix/store/m0mk8wjmpa08zz8zsm5cri0aqyvjj6fj-qtbase-5.15.16-bin/lib/qt-5.15.16/plugins/platforms/../../../../../x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5XcbQpa.so.5(+0x6de2a) [0x7f4a514b3e2a]
#30  /nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib/libglib-2.0.so.0(+0x6181e) [0x7f4a531b881e]
#31  /nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib/libglib-2.0.so.0(+0x63a90) [0x7f4a531baa90]
#32  /nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib/libglib-2.0.so.0(g_main_context_iteration+0x2c) [0x7f4a531bb2bc]
#33  0x7f4a57a53469 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5+0x69
#34  0x7f4a579f3ff2 in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5+0x132
#35  0x7f4a579fcee2 in QCoreApplication::exec() from /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5+0x92
#36  0x7f4a5b40af1f in Gui::Application::runApplication() from /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/lib/libFreeCADGui.so+0xbbf
#37  /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/bin/freecad() [0x407ce6]
#38  /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x2a47e) [0x7f4a5705a47e]
#39  /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x89) [0x7f4a5705a539]
#40  /nix/store/7p308w4c1pasdwv95ql0rwam48mcd0hr-freecad-1.0.1/bin/freecad() [0x408055]
```
No other log output.
~~Interestingly, this is a qt segfault, not netgen.~~ Nvm, thats just event handling, the crash happens in netgen.
