From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bambu-studio
Date: Mon, 27 Jan 2025 00:56:05 +0000
Message-ID: <377178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377178
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

**Note: I've tried unstable and master, which failed pretty much identically.**

1. Build bambu-studio

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285521940

### Relevant log output
```console
Log too long, I'll only paste the last 25 lines for now.

       last 25 log lines:
       >                  from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Cartesian/Weighted_point_2.h:23,
       >                  from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Cartesian/Cartesian_base.h:25,
       >                  from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Simple_cartesian.h:20,
       >                  from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Exact_predicates_exact_constructions_kernel.h:20,
       >                  from /build/source/src/libigl/igl/copyleft/cgal/assign.h:12,
       >                  from /build/source/src/libigl/igl/copyleft/cgal/mesh_boolean.cpp:11,
       >                  from /build/source/src/libigl/igl/copyleft/cgal/mesh_boolean.h:226,
       >                  from /build/source/src/libslic3r/MeshBoolean.cpp:9:
       > In copy constructor 'boost::tuples::cons<HT, TT>::cons(const boost::tuples::cons<HT, TT>&) [with HT = CGAL::Point_3<CGAL::Epick>; TT = boost::tuples::cons<double, boost::tuples::cons<CGAL::Sign, boost::tuples::null_type> >]',
       >     inlined from 'boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>::tuple(boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>&&)' at include/boost/tuple/detail/tuple_basic.hpp:479:7,
       >     inlined from 'CGAL::SphereC3<CGAL::Epick>::SphereC3(CGAL::SphereC3<CGAL::Epick>&&)' at /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Cartesian/Sphere_3.h:28:7,
       >     inlined from 'CGAL::Sphere_3<CGAL::Epick>::Sphere_3(CGAL::Sphere_3<CGAL::Epick>&&)' at /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Sphere_3.h:31:7,
       >     inlined from 'constexpr std::pair<_T1, _T2>::pair(_U1&&, _U2&&) [with _U1 = CGAL::Sphere_3<CGAL::Epick>; _U2 = bool; typename std::enable_if<(std::_PCC<true, _T1, _T2>::_MoveConstructiblePair<_U1, _U2>() && std::_PCC<true, _T1, _T2>::_ImplicitlyMoveConvertiblePair<_U1, _U2>()), bool>::type <anonymous> = true; _T1 = CGAL::Sphere_3<CGAL::Epick>; _T2 = bool]' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/stl_pair.h:882:4,
       >     inlined from 'constexpr std::pair<typename std::__strip_reference_wrapper<typename std::decay<_Tp>::type>::__type, typename std::__strip_reference_wrapper<typename std::decay<_Tp2>::type>::__type> std::make_pair(_T1&&, _T2&&) [with _T1 = CGAL::Sphere_3<CGAL::Epick>; _T2 = bool]' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/stl_pair.h:1137:72,
       >     inlined from 'std::pair<CGAL::Sphere_3<CGAL::Epick>, bool> CGAL::Epic_converter<IK>::operator()(const typename IK::Sphere_3&) const [with IK = CGAL::Simple_cartesian<CGAL::Interval_nt<false> >]' at /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Epic_converter.h:331,
       >     inlined from 'CGAL::Static_filtered_predicate<AK, FP, EpicP>::result_type CGAL::Static_filtered_predicate<AK, FP, EpicP>::operator()(const A1&, const A2&) const [with A1 = CGAL::Sphere_3<CGAL::Epeck>; A2 = CGAL::Bbox_3; AK = CGAL::Simple_cartesian<CGAL::Interval_nt<false> >; FP = CGAL::Filtered_predicate<CGAL::CommonKernelFunctors::Do_intersect_3<CGAL::Simple_cartesian<__gmp_expr<__mpq_struct [1], __mpq_struct [1]> > >, CGAL::CommonKernelFunctors::Do_intersect_3<CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >, CGAL::Exact_converter<CGAL::Epeck, CGAL::Simple_cartesian<__gmp_expr<__mpq_struct [1], __mpq_struct [1]> > >, CGAL::Approx_converter<CGAL::Epeck, CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >, true>; EpicP = CGAL::internal::Static_filters_predicates::Do_intersect_3<CGAL::Filtered_kernel_base<CGAL::Type_equality_wrapper<CGAL::Cartesian_base_no_ref_count<double, CGAL::Epick>, CGAL::Epick> >, CGAL::internal::Static_filters<CGAL::Filtered_kernel_base<CGAL::Type_equality_wrapper<CGAL::Cartesian_base_no_ref_count<double, CGAL::Epick>, CGAL::Epick> > > >]' at /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Static_filtered_predicate.h:44,
       >     inlined from 'CGAL::Comparison_result CGAL::AABB_traits<GeomTraits, AABBPrimitive, BboxMap>::Compare_distance::operator()(const Point&, const CGAL::AABB_traits<GeomTraits, AABBPrimitive, BboxMap>::Bounding_box&, const Point&, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive<CGAL::Epeck, __gnu_cxx::__normal_iterator<CGAL::Triangle_3<CGAL::Epeck>*, std::vector<CGAL::Triangle_3<CGAL::Epeck> > > >; BboxMap = CGAL::Default]' at /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/AABB_traits.h:420:
       > include/boost/tuple/detail/tuple_basic.hpp:314:27: warning: '<unnamed>.CGAL::Sphere_3<CGAL::Epick>::<unnamed>.CGAL::SphereC3<CGAL::Epick>::base.boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>::<unnamed>.boost::tuples::cons<CGAL::Point_3<CGAL::Epick>, boost::tuples::cons<double, boost::tuples::cons<CGAL::Sign, boost::tuples::null_type> > >::head' may be used uninitialized [-Wmaybe-uninitialized]
       > In file included from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Static_filtered_predicate.h:15,
       >                  from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Lazy_kernel.h:18,
       >                  from /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Exact_predicates_exact_constructions_kernel.h:27:
       > /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Epic_converter.h: In function 'CGAL::Comparison_result CGAL::AABB_traits<GeomTraits, AABBPrimitive, BboxMap>::Compare_distance::operator()(const Point&, const CGAL::AABB_traits<GeomTraits, AABBPrimitive, BboxMap>::Bounding_box&, const Point&, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive<CGAL::Epeck, __gnu_cxx::__normal_iterator<CGAL::Triangle_3<CGAL::Epeck>*, std::vector<CGAL::Triangle_3<CGAL::Epeck> > > >; BboxMap = CGAL::Default]':
       > /nix/store/5xiw6z7449qk21b5nsqhn0xvmp9s45mf-cgal-5.6.2/include/CGAL/Epic_converter.h:331: note: '<anonymous>' declared here
       >   331 |     return std::make_pair(Sphere_3(), false);
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/m2c2lj9phjly4qhg9xmax6947f8qiqp2-bambu-studio-01.10.01.50.drv'.
```
### Additional context

I'm not sure that the hydra link is identical to this build. But I assume it is.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250116.ae06b9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mq2r64lsm5swkhad40wspwsb8z20lw4f-source`

### Notify maintainers

@zhaofengli @dsluijk

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377178
