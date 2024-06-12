From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Wed, 12 Jun 2024 20:04:39 +0000
Message-ID: <318210.c2163807503@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2163807503
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey and sorry it took me a while to get back to this. It'd be nice to get your approval upon the 4.3.2 version bump (haven't even built it yet):

It's all good :) I'm just happy someone is even looking into this, to begin with. As to the 4.3.2 version bump, what do you need my approval of specifically? I'm sorry, I'm still very unfamiliar with the Nix ecosystem as a whole. Although, I have built the 4.3.2 on my machine and tried `./result/bin/mscore`, everything seems to work (I've tried playing some tracks, editing them, etc), including the Muse Sounds.

![image](https://github.com/NixOS/nixpkgs/assets/43757589/fd97147c-b099-40d1-a143-c0f31012815f)

Additionally, I've done some more debugging: It seems like:
* running `mscore` in the terminal (tested with `fish` + `bash`)
* doing `nix-shell -p mscore` and then `mscore` in the terminal (tested with `fish` & `bash`)
* launching `MuseScore` from the Desktop Entry

all had the issue of Muse Sounds not being available to use. However, doing:
* `nix run nixpkgs#musescore`
* `readlink $(which mscore) | source` (in `fish`) / `eval "$(readlink $(which mscore))"` (in `bash`)
* `nix-build '<nixpkgs>' --attr musescore`, `cd` into the output directory, then do `./result/bin/mscore`

all have Muse Sounds available to use. So this seems to be more of an issue with my shell environment somehow, and I honestly have no clue why this is the case, or where to start looking.

> So I tried to download all of the sounds mentioned above, and still I can see the muse sounds profile... I don't know what else I can suggest to debug this :/

That's a bummer. I mean, I guess I could always just use the AppImage version; It's not a big deal. Thank you for looking into it at least. Honestly, it could just be something arbitrary only in my machine in particular.

> Wait where do you see these lines? I don't see them in either muse-sounds-manager's logs nor in Musescore's ...

Sorry, I should've clarified: The logs I sent earlier are from MuseScore (I just ran `mscore` in the terminal). I didn't share Muse Sounds Manager's logs since nothing seems out of place there.
Here's the full logs of me only running `mscore` in the terminal and then closing the MuseScore window shortly afterwards:
```
01:54:00.132 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/fdnt/.local/share/MuseScore/MuseScore4/logs/MuseScore_240613_015400.log
01:54:00.133 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore 4.3.1, build number  ===
01:54:00.133 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System language code: "en-US" 
01:54:00.133 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
01:54:00.133 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
01:54:00.134 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
01:54:00.134 | INFO  | 140689398564544 | IpcServer::listen | id: "8705bf91ee864acc899fdb054e5fb9bb" 
01:54:00.217 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
01:54:00.263 | ERROR | main_thread     | MuseSamplerLibHandler::init | Could not init lib
01:54:00.263 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
01:54:00.263 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
01:54:00.263 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
01:54:00.267 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/fdnt/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
01:54:00.267 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/fdnt/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
01:54:00.753 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.753 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.753 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.753 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.754 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.754 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.754 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.754 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.754 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.755 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.755 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.755 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.755 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.755 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.756 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.756 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:00.756 | ERROR | main_thread     | App::run        | error: qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"

01:54:00.756 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/UiComponents/FlatButton.qml:179:5: QML Loader: Binding loop detected for property "itemImplicitWidth"
01:54:03.458 | INFO  | main_thread     | Profiler        | 

Main thread. Top 150 by sum time (total count: 74)
Function                                                    Call time         Call count        Sum time          
PluginsService::init                                        798.420 ms        1                 798.420 ms        
PluginsService::readPlugins                                 795.642 ms        1                 795.642 ms        
StartupScenario::run                                        37.345 ms         1                 37.345 ms         
DockWindow::loadPage                                        37.080 ms         1                 37.080 ms         
SoundFontRepository::loadSoundFonts                         26.517 ms         1                 26.517 ms         
DockWindow::loadPageContent                                 21.456 ms         1                 21.456 ms         
DockWindow::addDock                                         1.949 ms          11                21.437 ms         
AbstractMenuModel::setItems                                 1.001 ms          20                20.022 ms         
InstrumentsRepository::load                                 16.293 ms         1                 16.293 ms         
DockWindow::loadPanels                                      9.134 ms          1                 9.134 ms          
DockWindow::loadToolBars                                    6.664 ms          1                 6.664 ms          
DockBase::componentComplete                                 0.091 ms          57                5.191 ms          
AppMenuModel::load                                          4.812 ms          1                 4.812 ms          
DockWindow::restoreLayout                                   1.769 ms          2                 3.538 ms          
DockWindow::restorePageState                                3.490 ms          1                 3.490 ms          
DockWindow::onQuit                                          2.626 ms          1                 2.626 ms          
PluginsService::registerShortcuts                           2.460 ms          1                 2.460 ms          
ShortcutsRegister::reload                                   2.129 ms          1                 2.129 ms          
DockWindow::savePageState                                   1.313 ms          1                 1.313 ms          
ShortcutsRegister::readFromFile                             0.629 ms          2                 1.259 ms          
dock::clearRegistry                                         0.554 ms          2                 1.108 ms          
DockWindow::windowState                                     0.531 ms          2                 1.063 ms          
DockWindow::loadTopLevelToolBars                            0.966 ms          1                 0.966 ms          
DockBase::applySizeConstraints                              0.034 ms          16                0.548 ms          
ShortcutsRegister::mergeShortcuts                           0.231 ms          2                 0.462 ms          
LanguagesService::init                                      0.416 ms          1                 0.416 ms          
UiActionsRegister::updateShortcutsAll                       0.208 ms          2                 0.415 ms          
SymNames::loadNameToSymIdHash                               0.399 ms          1                 0.399 ms          
LanguagesService::setCurrentLanguage                        0.345 ms          1                 0.345 ms          
PluginsService::scanFileSystemForPlugins                    0.306 ms          1                 0.306 ms          
ShortcutsRegister::expandStandardKeys                       0.147 ms          2                 0.293 ms          
NotationActionController::init                              0.266 ms          1                 0.266 ms          
InstrumentsRepository::loadStringTuningsPresets             0.260 ms          1                 0.260 ms          
NavigationControl::setPanel                                 0.002 ms          136               0.212 ms          
DockWindow::saveGeometry                                    0.209 ms          1                 0.209 ms          
AbstractCloudService::init                                  0.097 ms          2                 0.195 ms          
RecentFilesController::recentFilesList                      0.083 ms          2                 0.167 ms          
NotationStatusBarModel::load                                0.080 ms          2                 0.160 ms          
UiActionsRegister::updateEnabledAll                         0.038 ms          3                 0.113 ms          
ShortcutsRegister::makeUnique                               0.112 ms          1                 0.112 ms          
AbstractCloudService::readTokens                            0.056 ms          2                 0.111 ms          
DockWindow::initDocks                                       0.094 ms          1                 0.094 ms          
DockPanelMenuModel::load                                    0.007 ms          12                0.089 ms          
UiActionsRegister::updateCheckedAll                         0.086 ms          1                 0.086 ms          
NavigationController::onActiveRequested                     0.084 ms          1                 0.084 ms          
DockWindow::restoreGeometry                                 0.079 ms          1                 0.079 ms          
UiActionsRegister::updateEnabled                            0.061 ms          1                 0.061 ms          
LanguagesService::loadLanguages                             0.059 ms          1                 0.059 ms          
PluginsConfiguration::readPluginsConfiguration              0.058 ms          1                 0.058 ms          
DockWindow::componentComplete                               0.046 ms          1                 0.046 ms          
NavigationPanel::addControl                                 0.000 ms          134               0.039 ms          
NoteInputBarModel::data                                     0.000 ms          360               0.033 ms          
UiConfiguration::readThemes                                 0.029 ms          1                 0.029 ms          
NavigationPanel::setSection_property                        0.000 ms          48                0.023 ms          
RegisterAudioPluginsScenario::init                          0.012 ms          1                 0.012 ms          
UiContextResolver::currentUiContext                         0.003 ms          4                 0.011 ms          
KnownAudioPluginsRegister::load                             0.009 ms          1                 0.009 ms          
NavigationController::reg                                   0.001 ms          15                0.008 ms          
NavigationSection::addPanel                                 0.000 ms          26                0.007 ms          
DockPageView::init                                          0.006 ms          1                 0.006 ms          
DockWindow::registerDock                                    0.000 ms          11                0.005 ms          
InstrumentsRepository::loadMuseInstruments                  0.004 ms          1                 0.004 ms          
InstrumentsPanelTreeModel::clear                            0.003 ms          1                 0.003 ms          
UiArrangement::toolConfig                                   0.003 ms          1                 0.003 ms          
PluginsConfiguration::parsePluginsConfiguration             0.003 ms          1                 0.003 ms          
InspectorListModel::setElementList                          0.003 ms          1                 0.003 ms          
StartupScenario::onStartupPageOpened                        0.003 ms          1                 0.003 ms          
SlurSegment::avoidCollisions                                0.000 ms          6                 0.002 ms          
RegisterAudioPluginsScenario::registerNewPlugins            0.002 ms          1                 0.002 ms          
Workspace::rawData                                          0.000 ms          4                 0.001 ms          
RecentFilesController::init                                 0.001 ms          1                 0.001 ms          
ProjectAutoSaver::update                                    0.001 ms          1                 0.001 ms          
UiActionsRegister::updateChecked                            0.001 ms          1                 0.001 ms          
NavigationPanel::removeControl                              0.000 ms          1                 0.000 ms          


Other threads. Top 150 by sum time (total count: 3)
Function                                                    Call time         Call count        Sum time          
LearnService::th_requestPlaylist                            1359.170 ms       1                 1359.170 ms       
LearnService::th_requestPlaylist                            1359.046 ms       1                 1359.046 ms       
SynthResolver::resolveAvailableResources                    0.701 ms          1                 0.701 ms          



01:54:03.458 | INFO  | main_thread     | App::run        | activeThreadCount: 1
01:54:03.800 | ERROR | main_thread     | UpdateScenario::doCheckForUpdate | Unable to check for update, error: [1701] 
01:54:03.800 | INFO  | 140688811361984 | {anonymous}::alsaThread | exit
01:54:03.844 | INFO  | main_thread     | main            | Goodbye!! code: 0
```
As you can see, line 9~12 showed the error I mentioned earlier.
Again, thank you for taking your time looking into this.
