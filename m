From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnick: 2025.3.3 -> 2025.5.50
Date: Mon, 31 Mar 2025 03:20:15 +0000
Message-ID: <393607.r2728180800@nixpkgs.nixlore.dev>
In-Reply-To: <393607@nixpkgs.nixlore.dev>
References: <393607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393607#pullrequestreview-2728180800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log:
```shell
ninja: build stopped: subcommand failed.
note: keeping build directory '/tmp/nix-build-parabolic-2025.1.4.drv-0/build'
error: builder for '/nix/store/6y75wz45ik7kh2apvv0338y17vsj0bkn-parabolic-2025.1.4.drv' failed with exit code 1;
       last 25 log lines:
       >    43 |     void send(const ShellNotificationSentEventArgs& e, const App::AppInfo& info, const std::string& openText);
       >       |                                                        ~~~~~~~~~~~~~~~~~~~~^~~~
       > /build/source/org.nickvision.tubeconverter.gnome/src/views/mainwindow.cpp: In member function 'void Nickvision::TubeConverter::GNOME::Views::MainWindow::help()':
       > /build/source/org.nickvision.tubeconverter.gnome/src/views/mainwindow.cpp:439:21: warning: 'void gtk_show_uri(GtkWindow*, const char*, guint32)' is deprecated: Use 'gtk_uri_launcher_launch' instead [-Wdeprecated-declarations]
       >   439 |         gtk_show_uri(GTK_WINDOW(m_window), helpUrl.c_str(), GDK_CURRENT_TIME);
       >       |         ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/j8w09qk0waaiirlpr11as2ykq9n10vsj-gtk4-4.16.12-dev/include/gtk-4.0/gtk/gtk.h:249,
       >                  from /nix/store/5jbsdklmyf8d0mxnn3lip1kc0y86ydsy-libadwaita-1.6.4-dev/include/libadwaita-1/adwaita.h:9,
       >                  from /build/source/org.nickvision.tubeconverter.gnome/include/views/mainwindow.h:6,
       >                  from /build/source/org.nickvision.tubeconverter.gnome/src/views/mainwindow.cpp:1:
       > /nix/store/j8w09qk0waaiirlpr11as2ykq9n10vsj-gtk4-4.16.12-dev/include/gtk-4.0/gtk/deprecated/gtkshow.h:45:6: note: declared here
       >    45 | void gtk_show_uri (GtkWindow  *parent,
       >       |      ^~~~~~~~~~~~
       > [36/43] Building CXX object org.nickvision.tubeconverter.gnome/CMakeFiles/org.nickvision.tubeconverter.gnome.dir/src/views/preferencesdialog.cpp.o
       > [37/43] Building CXX object org.nickvision.tubeconverter.gnome/CMakeFiles/org.nickvision.tubeconverter.gnome.dir/src/views/adddownloaddialog.cpp.o
       > /build/source/org.nickvision.tubeconverter.gnome/src/views/adddownloaddialog.cpp: In member function 'void Nickvision::TubeConverter::GNOME::Views::AddDownloadDialog::onFileTypeSingleChanged()':
       > /build/source/org.nickvision.tubeconverter.gnome/src/views/adddownloaddialog.cpp:272:54: warning: narrowing conversion of 'adw_combo_row_get_selected(((Nickvision::TubeConverter::GNOME::Views::AddDownloadDialog*)this)->Nickvision::TubeConverter::GNOME::Views::AddDownloadDialog::Nickvision::TubeConverter::GNOME::Helpers::DialogBase.Nickvision::TubeConverter::GNOME::Helpers::DialogBase::m_builder.Nickvision::TubeConverter::GNOME::Helpers::Builder::get<_AdwComboRow>(std::__cxx11::basic_string<char>(((const char*)"fileTypeSingleRow"), std::allocator<char>())))' from 'guint' {aka 'unsigned int'} to 'int' [-Wnarrowing]
       >   272 |         int fileTypeIndex{ adw_combo_row_get_selected(m_builder.get<AdwComboRow>("fileTypeSingleRow")) };
       >       |                            ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/org.nickvision.tubeconverter.gnome/src/views/adddownloaddialog.cpp: In member function 'void Nickvision::TubeConverter::GNOME::Views::AddDownloadDialog::onFileTypePlaylistChanged()':
       > /build/source/org.nickvision.tubeconverter.gnome/src/views/adddownloaddialog.cpp:368:54: warning: narrowing conversion of 'adw_combo_row_get_selected(((Nickvision::TubeConverter::GNOME::Views::AddDownloadDialog*)this)->Nickvision::TubeConverter::GNOME::Views::AddDownloadDialog::Nickvision::TubeConverter::GNOME::Helpers::DialogBase.Nickvision::TubeConverter::GNOME::Helpers::DialogBase::m_builder.Nickvision::TubeConverter::GNOME::Helpers::Builder::get<_AdwComboRow>(std::__cxx11::basic_string<char>(((const char*)"fileTypePlaylistRow"), std::allocator<char>())))' from 'guint' {aka 'unsigned int'} to 'int' [-Wnarrowing]
       >   368 |         int fileTypeIndex{ adw_combo_row_get_selected(m_builder.get<AdwComboRow>("fileTypePlaylistRow")) };
       >       |                            ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > [38/43] Building CXX object org.nickvision.tubeconverter.gnome/CMakeFiles/org.nickvision.tubeconverter.gnome.dir/src/application.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/6y75wz45ik7kh2apvv0338y17vsj0bkn-parabolic-2025.1.4.drv'.

Compilation exited abnormally with code 1 at Sun Mar 30 23:17:24, duration 0:02:36
```
Likely just a library mismatch, so libnick should be kept back until parabolic updates to the new library.
