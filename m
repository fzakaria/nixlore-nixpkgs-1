From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore-4.5.2: segfault when opening project
Date: Wed, 09 Jul 2025 16:06:44 +0000
Message-ID: <423824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423824
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When opening Musescore and opening a project, Musescore segfaults and exits.

### Steps to reproduce

1. Open Musescore
2. Open a project
3. Observe the resultant segfault

### Expected behaviour

The project opens in Musescore.

### Screenshots

_No response_

### Relevant log output

```console
11:03:13.807 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/usr/.local/share/MuseScore/MuseScore4/logs/MuseScore_250709_110313.log
11:03:13.807 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore Studio 4.5.2, build:  ===
11:03:13.849 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System language code: "en-Latn-US" 
11:03:13.855 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
11:03:13.855 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
11:03:13.856 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
11:03:13.856 | INFO  | 140491937019584 | IpcServer::listen | id: "e711265850f14055a967fa86a08a39ba" 
11:03:13.863 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
11:03:14.075 | INFO  | main_thread     | LinuxAudioDriver::open | Connected to default with bufferSize 1024, sampleRate 44100, channels:  2
11:03:14.076 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: /home/usr/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
11:03:14.076 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
11:03:14.077 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
11:03:14.077 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
11:03:14.077 | INFO  | 140491886663360 | AudioEngine::setAudioChannelsCount | Audio channels: 2
11:03:14.077 | INFO  | 140491886663360 | AudioEngine::setSampleRate | Sample rate: 44100
11:03:14.077 | INFO  | 140491886663360 | AudioEngine::setReadBufferSize | Read buffer size: 1024
11:03:14.081 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/usr/.local/share/MuseScore/MuseScore4/shortcuts.xml"): device not open
11:03:14.082 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/usr/.local/share/MuseScore/MuseScore4/midi_mappings.xml"): device not open
11:03:14.085 | ERROR | main_thread     | ToursService::initTours | failed read file: :/resources/tours.json, err: [406] An error occurred when reading from the file
11:03:14.103 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/usr/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
11:03:14.103 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/usr/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
11:03:15.813 | INFO  | main_thread     | GuiApp::perform | Using graphics api: "opengl" 
11:03:15.814 | INFO  | main_thread     | GuiApp::perform | Detecting problems with graphics api
11:03:17.589 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:17.589 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:17.589 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:17.590 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:17.855 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:17.856 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:17.856 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:17.856 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:17.873 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:17.873 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:17.874 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:17.874 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:17.900 | WARN  | main_thread     | AbstractMenuModel::makeMenuItem | not found action: manage-plugins
11:03:17.903 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.903 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.906 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.906 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.909 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.909 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.911 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.911 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.914 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.914 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.917 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.917 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.919 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.919 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.922 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

11:03:17.922 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
11:03:17.923 | ERROR | main_thread     | DockWindow::restoreGeometry | Could not restore the window geometry!
11:03:17.948 | INFO  | main_thread     | AudioOutputDeviceController::init | Available output devices changed, checking connection...
11:03:17.964 | ERROR | main_thread     | ExtensionsConfiguration::manifestConfigs | failed read config data, err: [406] An error occurred when reading from the file, file: /home/usr/.local/share/MuseScore/MuseScore4/plugins/plugins.json
11:03:18.172 | ERROR | main_thread     | DockWindow::restorePageState | Could not restore the state of "Home" !
11:03:18.173 | WARN  | main_thread     | Qt              | QObject::connect(DockToolBar_QMLTYPE_172, WindowContent_QMLTYPE_1): unique connections require a pointer to member function of a QObject subclass
11:03:18.173 | WARN  | main_thread     | Qt              | QObject::connect(DockToolBar_QMLTYPE_172, WindowContent_QMLTYPE_1): unique connections require a pointer to member function of a QObject subclass
11:03:18.173 | WARN  | main_thread     | Qt              | QObject::connect(DockToolBar_QMLTYPE_172, WindowContent_QMLTYPE_1): unique connections require a pointer to member function of a QObject subclass
11:03:18.480 | INFO  | main_thread     | GuiApp::perform | No problems detected with graphics api
11:03:19.682 | ERROR | main_thread     | UpdateScenario::doCheckForUpdate | Unable to check for update, error: [1701] 
11:03:26.167 | INFO  | main_thread     | ActionsDispatcher::doDispatch | try call action: file-open
11:03:26.167 | INFO  | main_thread     | ProjectActionsController::openProject | Try open project: url = "file:///home/usr/org/tfb/Better Together.mscz" , displayNameOverride = "Better Together" 
11:03:26.690 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: could not link RehearsalMark at staff 1
11:03:26.690 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: linked elements have different types: StaffText, RehearsalMark. Input file corrupted?
11:03:26.690 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: could not link StaffText at staff 1
11:03:26.704 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: could not link Tempo at staff 1
11:03:26.705 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: linked elements have different types: RehearsalMark, KeySig. Input file corrupted?
11:03:26.705 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: could not link RehearsalMark at staff 1
11:03:26.705 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: linked elements have different types: StaffText, Tempo. Input file corrupted?
11:03:26.705 | WARN  | main_thread     | TRead::readItemProperties | EngravingItem::readProperties: could not link StaffText at staff 1
11:03:27.592 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:27.592 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:27.594 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

11:03:27.594 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
11:03:28.004 | ERROR | main_thread     | DockWindow::restorePageState | Could not restore the state of "Notation" !
11:03:28.007 | ERROR | main_thread     | crashCallback   | Oops! Application crashed with signal: [11] SIGSEGV-Invalid memory reference
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.05 (Warbler), 25.05.20250708.88983d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source`

### Notify maintainers

@vandenoever @doronbehar @orivej

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423824
