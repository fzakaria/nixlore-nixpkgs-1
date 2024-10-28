From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtCreator's QML profiler no longer works
Date: Mon, 28 Oct 2024 10:35:58 +0000
Message-ID: <351859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351859
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Something has broken the QML profiler in QtCreator, most likely with the Qt 6.8 update:
```
admin@msi:~/ > qtcreator
qt6ct: unable to find qt6ct proxy style
Cannot update Qt version information from /nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/bin/qmake: qmake "/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/bin/qmake" is not an executable..
If this appears when running Qt Creator in Qt Creator make sure to disable "Add build library search path to LD_LIBRARY_PATH"
beginResetModel called on QtSupport::Internal::ExampleSetModel(0x7f0426ffda18) without calling endResetModel first
endResetModel called on QtSupport::Internal::ExampleSetModel(0x7f0426ffda18) without calling beginResetModel first
Timeline::TimelineModel is neither a default constructible QObject, nor a default- and copy-constructible Q_GADGET, nor marked as uncreatable.
You should not use it as a QML type.
qrc:/qt/qml/QtCreator/Tracing/MainView.qml:120:5: Type TimelineLabels unavailable
         TimelineLabels {
         ^
qrc:/qt/qml/QtCreator/Tracing/TimelineLabels.qml:73:21: Type CategoryLabel unavailable
                         CategoryLabel {
                         ^
qrc:/qt/qml/QtCreator/Tracing/CategoryLabel.qml:122:5: Type ImageToolButton unavailable
         ImageToolButton {
         ^
qrc:/qt/qml/QtCreator/Tracing/ImageToolButton.qml:25:17: PaddedRectangle is not a type
         background: PaddedRectangle {
                     ^
qrc:/qt/qml/QtCreator/QmlProfiler/QmlProfilerFlameGraphView.qml:7:1: Type FlameGraphView unavailable
     FlameGraphView {
     ^
qrc:/qt/qml/QtCreator/Tracing/FlameGraphView.qml:247:9: Type RangeDetails unavailable
             RangeDetails {
             ^
qrc:/qt/qml/QtCreator/Tracing/RangeDetails.qml:82:9: Type ImageToolButton unavailable
             ImageToolButton {
             ^
qrc:/qt/qml/QtCreator/Tracing/ImageToolButton.qml:25:17: PaddedRectangle is not a type
         background: PaddedRectangle {
                     ^
qt.core.qobject.connect: QObject::connect: Cannot connect (nullptr)::typeSelected(int) to QmlProfiler::Internal::FlameGraphView::typeSelected(int)
QLayout: Attempting to add QLayout "" to QmlProfiler::Internal::Quick3DFrameView "QmlProfiler.Quick3DFrame.Dock", which already has a layout
QLayout: Attempting to add QLayout "" to QmlProfiler::Internal::Quick3DFrameView "QmlProfiler.Quick3DFrame.Dock", which already has a layout
SOFT ASSERT [02:31:35.342]: "runConfig" in /build/qt-creator-opensource-src-14.0.2/src/plugins/projectexplorer/runcontrol.cpp:375
qt.qpa.wayland: eglSwapBuffers failed with 0x300d, surface: 0x0
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. open qt creator
2. attach to a qml application
3. notice none of the qml based profiler tooling work, and the log contains the above error

### Expected behavior
QML Profiler working as it did before

### Screenshots
![image](https://github.com/user-attachments/assets/d4203a57-c321-4eaf-af7e-466f944f22db)

### Additional context
This worked a couple weeks ago, likely right up to 6.8.

### Notify maintainers

@wineee

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351859
